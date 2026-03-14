import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Custombodyauth extends StatelessWidget {
  const Custombodyauth({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30),
      child: Text(
        title,

        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodySmall!.copyWith(color: colorApp.grey),
      ),
    );
  }
}
