// ignore_for_file: avoid_print, override_on_non_overriding_member, strict_top_level_inference

import 'dart:io';

import 'package:admin_e_commerce_app/controller/categories/view_controller.dart';
import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/function/uploadfile.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/categories_data.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class AddcategoriesController extends GetxController {
  getData() {}
  initialData() {}
}

class AddcategoriesControllerImp extends AddcategoriesController {
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  CategoriesData catData = CategoriesData(Get.find());
  late TextEditingController name;
  late TextEditingController namear;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  File? file;

  chooseImage() async {
    file = await fileUploadGallery();
    update();
  }

  @override
  addData() async {
    if (file == null) {
      Get.snackbar("Warning", "Please Choose Image");
      return;
    }

    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      Map data = {"name": name.text, "namear": namear.text};

      try {
        var response = await catData.addData(data, file!);
        print('===== $response =====');

        statusRequest = handelingData(response);

        if (statusRequest == StatusRequest.success) {
          if (response['status'] == 'success') {
            Get.toNamed(AppRoute.viewcategories);
            categoriesControllerImp c = Get.find();
            c.getData();
          } else {
            statusRequest = StatusRequest.failure;
            update();
          }
        }
      } catch (e) {
        print("Error adding category: $e");
        statusRequest = StatusRequest.failure;
      }

      update();
    }
  }

  @override
  initialData() {}

  @override
  void onInit() {
    name = TextEditingController();
    namear = TextEditingController();
    getData();
    super.onInit();
  }
}
