// ignore_for_file: avoid_print, override_on_non_overriding_member

import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/categories_data.dart';
import 'package:admin_e_commerce_app/data/model/categoriesmodel.dart';
import 'package:get/get.dart';

abstract class categoriesController extends GetxController {
  getData() {}
  initialData() {}
}

class categoriesControllerImp extends categoriesController {
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  CategoriesData catData = CategoriesData(Get.find());
  List<Categoriesmodel> data = [];

  @override
  getData() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();

    var response = await catData.getData();
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List datalist = response['data'];
        data.addAll(datalist.map((e) => Categoriesmodel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  // ignore: strict_top_level_inference
  deleteCategory(String id, String imagename) {
    catData.deleteData({"id": id, "imagename": imagename});
    data.removeWhere((element) => element.categoriesId == id);
    Get.toNamed(AppRoute.viewcategories);
    categoriesControllerImp c = Get.find();
    c.getData();
    update();
  }

  @override
  initialData() {}

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  back() {
    Get.offAllNamed(AppRoute.navigation);
    return Future.value(false);
  }
}
