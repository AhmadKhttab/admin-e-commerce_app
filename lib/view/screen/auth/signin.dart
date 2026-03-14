import 'package:admin_e_commerce_app/controller/signin_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/function/alertexitapp.dart';
import 'package:admin_e_commerce_app/core/function/validinput.dart';
import 'package:admin_e_commerce_app/view/widget/auth/customTextformfiled.dart';
import 'package:admin_e_commerce_app/view/widget/auth/customTitleAuth.dart';
import 'package:admin_e_commerce_app/view/widget/auth/custombodyauth.dart';
import 'package:admin_e_commerce_app/view/widget/auth/custombuttonatuh.dart';
import 'package:admin_e_commerce_app/view/widget/auth/customlogo.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';
import 'package:get/utils.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SigninControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      appBar: AppBar(
        title: Text('11'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: WillPopScope(
        onWillPop: alertExitApp,
        child: GetBuilder<SigninControllerImp>(
          builder: (controller) => HandelingDatRequest(
            statusRequest: controller.statusRequest,
            widget: Form(
              key: controller.formkey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Customlogo(),
                      SizedBox(height: 10),
                      CustomTitleAuth(title: '12'.tr),
                      SizedBox(height: 20),
                      Custombodyauth(title: '13'.tr),
                      SizedBox(height: 45),
                      Customtextformfield(
                        mycontroller: controller.email,
                        keyboardType: TextInputType.emailAddress,
                        hintText: '14'.tr,
                        labelText: '15'.tr,
                        suffixIcon: Icons.email_outlined,
                        validator: (value) {
                          return validInpt(value!, 'email', 5, 50);
                        },
                      ),
                      SizedBox(height: 20),
                      Customtextformfield(
                        mycontroller: controller.password,
                        isPassword: true,
                        hintText: '16'.tr,
                        labelText: '17'.tr,
                        suffixIcon: Icons.lock_outline,
                        validator: (value) {
                          return validInpt(value!, 'password', 6, 25);
                        },
                      ),
                      SizedBox(height: 10),

                      SizedBox(height: 40),
                      Custombuttonatuh(
                        title: '19'.tr,
                        onPressed: () {
                          controller.signin();
                        },
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
