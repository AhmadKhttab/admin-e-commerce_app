import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/orders/detailsorders.dart';
import 'package:admin_e_commerce_app/data/model/cartmodel.dart';
import 'package:admin_e_commerce_app/data/model/ordersmodel.dart';
import 'package:get/get.dart';

class DetailsordersController extends GetxController {}

class DetailsordersControllerImp extends DetailsordersController {
  late ordersModel ordersmodel;

  List<cartModel> data = [];

  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  detailsOrdersData detailsorderdata = detailsOrdersData(Get.find());

  @override
  void onInit() {
    ordersmodel = Get.arguments['ordersModel'];
    getDetailsOrderData();
    super.onInit();
  }

  getDetailsOrderData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await detailsorderdata.getData(ordersmodel.ordersId!);
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => cartModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
