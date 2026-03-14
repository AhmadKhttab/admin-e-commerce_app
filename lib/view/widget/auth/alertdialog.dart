import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String middleText;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.middleText,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(title: Text(title), content: Text(middleText));
  }
}
