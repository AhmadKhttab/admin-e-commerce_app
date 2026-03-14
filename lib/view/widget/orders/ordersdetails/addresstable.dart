import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Addresstable extends StatelessWidget {
  const Addresstable({
    super.key,
    required this.addresscity,
    required this.addressstreet,
  });
  final String addresscity;
  final String addressstreet;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: colorApp.primary.withOpacity(.12),
            child: Icon(Icons.location_on, color: colorApp.primary),
          ),
          title: Text(
            "Shipping Address",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text("$addresscity $addressstreet"),
        ),
      ),
    );
  }
}
