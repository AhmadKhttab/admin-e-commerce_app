// // ignore_for_file: avoid_print, override_on_non_overriding_member

// import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
// import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
// import 'package:admin_e_commerce_app/core/services/services.dart';
// import 'package:get/get.dart';

// abstract class TestController extends GetxController {
//   getData() {}
//   initialData() {}
// }

// class TestControllerImp extends TestController {
//   MyServices myServices = Get.find();
//   StatusRequest statusRequest = StatusRequest.none;
//   HomeData homeData = HomeData(Get.find());
//   List<dynamic> categories = [];
//   List<dynamic> items = [];

//   @override
//   getData() async {
//     statusRequest = StatusRequest.loading;
//     update();

//     var response = await homeData.getData();
//     print('===== $response =====');
//     statusRequest = handelingData(response);
//     if (statusRequest == StatusRequest.success) {
//       if (response['status'] == 'success') {
//       } else {
//         statusRequest = StatusRequest.failure;
//       }
//     }
//     update();
//   }

//   @override
//   initialData() {}

//   @override
//   void onInit() {
//     initialData();
//     super.onInit();
//   }
// }
