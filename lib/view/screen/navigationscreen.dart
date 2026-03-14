import 'package:admin_e_commerce_app/controller/navigation_controller.dart';
import 'package:admin_e_commerce_app/core/constant/listapp.dart';
import 'package:admin_e_commerce_app/view/widget/navigation/buttomnavbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Navigation extends StatelessWidget {
  const Navigation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NavigationControllerImp());
    return GetBuilder<NavigationControllerImp>(
      builder: (controller) => Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: widgetButtomnavbar(),
        body: IndexedStack(
          index: controller.currentPage,
          children: listApp().pages,
        ),
      ),
    );
  }
}
