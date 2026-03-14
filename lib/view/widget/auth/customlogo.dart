import 'package:admin_e_commerce_app/core/constant/imageasset.dart';
import 'package:flutter/material.dart';

class Customlogo extends StatelessWidget {
  const Customlogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(imageAsset.logo, height: 170);
  }
}
