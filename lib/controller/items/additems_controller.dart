// ignore_for_file: avoid_print, override_on_non_overriding_member, strict_top_level_inference

import 'dart:io';
import 'package:admin_e_commerce_app/controller/items/viewitems_controller.dart';
import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/function/uploadfile.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/categories_data.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/items_data.dart';
import 'package:admin_e_commerce_app/data/model/categoriesmodel.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AdditemsController extends GetxController {
  getData() {}
  initialData() {}
}

class AdditemsControllerImp extends AdditemsController {
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  ItemsData itemsData = ItemsData(Get.find());
  List<SelectedListItem> dropdownlist = [];
  late TextEditingController name;
  late TextEditingController namear;
  late TextEditingController desc;
  late TextEditingController descar;
  late TextEditingController count;
  late TextEditingController price;
  late TextEditingController discount;
  late TextEditingController dropdownname;
  late TextEditingController dropdownid;
  TextEditingController? catid;
  TextEditingController? catname;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  File? file;

  showOptionImage() {
    showBottomMenu(chooseImageCamera, chooseImageGallery);
  }

  chooseImageCamera() async {
    file = await imageUploadCamera();
    update();
  }

  chooseImageGallery() async {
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

      Map data = {
        "name": name.text,
        "namear": namear.text,
        "desc": desc.text,
        "descar": descar.text,
        "count": count.text,
        "price": price.text,
        "discount": discount.text,
        "date": DateTime.now().toString(),
        "catid": catid!.text,
      };

      try {
        var response = await itemsData.addData(data, file!);
        print('===== $response =====');

        statusRequest = handelingData(response);

        if (statusRequest == StatusRequest.success) {
          if (response['status'] == 'success') {
            Get.toNamed(AppRoute.viewitems);
            ViewitemsControllerImp c = Get.find();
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
    getCategories();
    name = TextEditingController();
    namear = TextEditingController();
    desc = TextEditingController();
    descar = TextEditingController();
    count = TextEditingController();
    price = TextEditingController();
    discount = TextEditingController();
    dropdownid = TextEditingController();
    dropdownname = TextEditingController();
    catid = TextEditingController();
    catname = TextEditingController();
    getData();
    super.onInit();
  }

  @override
  getCategories() async {
    CategoriesData catData = CategoriesData(Get.find());
    statusRequest = StatusRequest.loading;
    update();

    var response = await catData.getData();
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List<Categoriesmodel> data = [];
        List datalist = response['data'];
        data.addAll(datalist.map((e) => Categoriesmodel.fromJson(e)));
        for (int i = 0; i < data.length; i++) {
          dropdownlist.add(SelectedListItem(data: data[i].categoriesName));
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  showDropDown(BuildContext context) {
    DropDownState<String>(
      dropDown: DropDown<String>(
        data: [
          SelectedListItem<String>(data: 'Tokyo'),
          SelectedListItem<String>(data: 'New York'),
          SelectedListItem<String>(data: 'London'),
        ],
        onSelected: (List<SelectedListItem<String>> selectedItems) {
          SelectedListItem<String> selectedItem = selectedItems.first;

          dropdownname.text = selectedItem.data;

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(selectedItem.data)));
        },
      ),
    ).showModal(context);
  }
}
