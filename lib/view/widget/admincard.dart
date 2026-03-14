import 'package:flutter/material.dart';

class Admincard extends StatelessWidget {
  const Admincard({
    super.key,
    required this.onTap,
    required this.image,
    required this.text,
  });
  final Function()? onTap;
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset(image, width: 100), Text(text)],
        ),
      ),
    );
  }
}
