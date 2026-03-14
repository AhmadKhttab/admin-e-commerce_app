import 'dart:io';


import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> alertExitApp() {
  Get.defaultDialog(
    title: 'Warning',
    buttonColor: colorApp.primary,

    contentPadding: EdgeInsets.all(20),
    middleText: 'Are you sure to exit app',
    actions: [
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: colorApp.primary),
        onPressed: () {
          exit(0);
        },
        child: Text('Exit', style: TextStyle(color: colorApp.white)),
      ),
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: colorApp.primary),
        onPressed: () {
          Get.back();
        },
        child: Text('Cancel', style: TextStyle(color: colorApp.white)),
      ),
    ],
  );
  return Future.value(true);
}
