import 'package:admin_e_commerce_app/core/constant/imageasset.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/view/widget/admincard.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),

      body: ListView(
        children: [
          GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisExtent: 150,
            ),
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            children: [
              Admincard(
                onTap: () {
                  Get.toNamed(AppRoute.viewcategories);
                },
                image: imageAsset.categories,
                text: "categories",
              ),
              Admincard(
                onTap: () {
                  Get.toNamed(AppRoute.viewitems);
                },
                image: imageAsset.product,
                text: "Items",
              ),
              Admincard(onTap: () {}, image: imageAsset.users, text: "users"),
              Admincard(
                onTap: () {
                  Get.toNamed(AppRoute.navigation);
                },
                image: imageAsset.order,
                text: "order",
              ),

              Admincard(onTap: () {}, image: imageAsset.report, text: "report"),
              Admincard(
                onTap: () {},
                image: imageAsset.notification,
                text: "notification",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
