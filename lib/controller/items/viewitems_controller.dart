// ignore_for_file: override_on_non_overriding_member

import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/items_data.dart';
import 'package:admin_e_commerce_app/data/model/itemsmodel.dart';
import 'package:get/get.dart';

class ViewitemsController extends GetxController {
  getData() {}
}

class ViewitemsControllerImp extends ViewitemsController {
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  ItemsData itemsData = ItemsData(Get.find());
  List<itemsModel> data = [];

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await itemsData.getData();
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List listdata = response['data'];

        data.addAll(listdata.map((e) => itemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  void onInit() {
    getData();
    super.onInit();
  }
}
