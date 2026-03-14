// ignore_for_file: avoid_print, strict_top_level_inference

import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/orders/archivedata.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/orders/pendingorders.dart';
import 'package:admin_e_commerce_app/data/model/ordersmodel.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ArchiveorderController extends GetxController {
  getOrders() {}
  printTypeOrder(String val) {}
  printMethodType(String val) {}
  printOrderStatus(String val) {}
  refreshOrder() {}
}

class ArchiveorderControllerImp extends ArchiveorderController {
  List<ordersModel> data = [];
  late StatusRequest statusRequest;
  MyServices myServices = Get.find();
  archiveData archivedata = archiveData(Get.find());
  PendingordersData pendingordersData = PendingordersData(Get.find());
  @override
  getOrders() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await archivedata.getData();
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => ordersModel.fromJson(e)));
        update();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }

  approveOrders(String userid, String orderid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingordersData.approveOrders(userid, orderid);
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        update();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }

  @override
  String printTypeOrder(String val) {
    if (val == "0") {
      return ("Delivery");
    } else {
      return ("Recive");
    }
  }

  @override
  String printMethodType(String val) {
    if (val == "0") {
      return ("Cash on Delivery");
    } else {
      return ("Card payment");
    }
  }

  @override
  String printOrderStatus(String val) {
    if (val == "0") {
      return ("Await approval");
    } else if (val == "1") {
      return ("Order is being Prepare");
    } else if (val == "2") {
      return ("Ready to picked up");
    } else if (val == "3") {
      return ("On the way");
    } else {
      return ("Archive");
    }
  }

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  @override
  refreshOrder() {
    getOrders();
  }
}
