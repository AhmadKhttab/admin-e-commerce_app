// ignore_for_file: camel_case_types

import 'package:admin_e_commerce_app/controller/navigation_controller.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/constant/listapp.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class widgetButtomnavbar extends StatelessWidget {
  const widgetButtomnavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavigationControllerImp>(
      builder: (controller) => AnimatedBottomNavigationBar(
        inactiveColor: Colors.black.withOpacity(0.5),
        backgroundColor: colorApp.third,
        activeColor: colorApp.primary,
        gapLocation: GapLocation.none,
        gapWidth: 50,
        notchSmoothness: NotchSmoothness.softEdge,
        activeIndex: controller.currentPage,
        leftCornerRadius: 25,
        iconSize: 25,
        rightCornerRadius: 25,
        elevation: 0,
        icons: listApp().Icons,
        onTap: (index) {
          controller.changePage(index);
        },
      ),
    );
  }
}
