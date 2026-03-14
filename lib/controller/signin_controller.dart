// ignore_for_file: avoid_types_as_parameter_names

import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/function/handelingdata.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/data/datasource/remote/signin.dart';
import 'package:admin_e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class SigninController extends GetxController {
  Future<void> signin() async {}
}

class SigninControllerImp extends SigninController {
  late TextEditingController email;
  late TextEditingController password;

  final MyServices myServices = Get.find();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  StatusRequest statusRequest = StatusRequest.none;
  final SigninData signinData = SigninData(Get.find());

  // @override
  // Future<void> signin() async {
  //   if (!(formkey.currentState?.validate() ?? false)) return;

  //   statusRequest = StatusRequest.loading;
  //   update();

  //   final response = await signinData.postData(
  //     email.text.trim(),
  //     password.text.trim(),
  //   );
  //   print('=====$response=====');

  //   statusRequest = handelingData(response);

  //   if (statusRequest == StatusRequest.success) {
  //     if (response['status'] == 'success') {
  //       myServices.sharedPreferences.setString('step', '1');
  //       Get.offAllNamed(AppRoute.navigation);
  //     }
  //   } else {
  //     Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '60'.tr));
  //     statusRequest = StatusRequest.failure;
  //   }
  // }
  @override
  signin() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await signinData.postData(email.text, password.text);
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        myServices.sharedPreferences.setString('step', '1');
        Get.offAllNamed(AppRoute.homescreen);
      } else {
        Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '60'.tr));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}
