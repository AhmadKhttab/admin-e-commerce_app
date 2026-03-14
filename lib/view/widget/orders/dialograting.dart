// ignore_for_file: avoid_print

import 'package:admin_e_commerce_app/controller/orders/archiveorder_controller.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/constant/imageasset.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rating_dialog/rating_dialog.dart';

void showDilaogRating(BuildContext context, String ordersId) {
  final ArchiveorderControllerImp controller =
      Get.isRegistered<ArchiveorderControllerImp>()
      ? Get.find<ArchiveorderControllerImp>()
      : Get.put(ArchiveorderControllerImp());

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => RatingDialog(
      initialRating: 1.0,
      title: const Text(
        'Rating Dialog',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
      message: const Text(
        'Tap a star to set your rating. Add more description here if you want.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15),
      ),
      image: Image.asset(imageAsset.logo),
      submitButtonText: 'Submit',
      submitButtonTextStyle: TextStyle(
        color: colorApp.red,
        fontWeight: FontWeight.bold,
      ),
      commentHint: 'Write your comment',
      onCancelled: () => print('cancelled'),
      onSubmitted: (response) {
        // controller.submitRating(
        //   ordersId,
        //   response.rating,
        //   response.comment,
        // );
        Navigator.of(context).pop();
      },
    ),
  );
}
