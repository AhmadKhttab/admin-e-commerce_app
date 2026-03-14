// ignore_for_file: sized_box_for_whitespace, must_be_immutable

import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Custombuttonatuh extends StatelessWidget {
  Custombuttonatuh({super.key, required this.title, required this.onPressed});
  final String title;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        textColor: colorApp.white,
        color: colorApp.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Text(title, style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
