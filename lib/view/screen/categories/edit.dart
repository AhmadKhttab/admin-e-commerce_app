import 'package:admin_e_commerce_app/controller/categories/view_controller.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class editCategories extends StatelessWidget {
  const editCategories({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(categoriesControllerImp());
    return Scaffold(
      appBar: AppBar(title: Text("View")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoute.addcategories);
        },
        child: Icon(Icons.add),
      ),
      body: Container(),
    );
  }
}
