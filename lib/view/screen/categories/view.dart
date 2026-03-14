import 'package:admin_e_commerce_app/controller/categories/view_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class viewCategories extends StatelessWidget {
  const viewCategories({super.key});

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
      body: GetBuilder<categoriesControllerImp>(
        builder: ((controller) => HandelingDataView(
          statusRequest: controller.statusRequest,
          widget: WillPopScope(
            onWillPop: () {
              return controller.back();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                itemCount: controller.data.length,
                itemBuilder: (context, index) => Card(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: EdgeInsets.all(4),
                          child: Image.network(
                            height: 80,
                            "${Applink.imageCategories}/${controller.data[index].categoriesImage}",
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: ListTile(
                          trailing: IconButton(
                            onPressed: () {
                              Get.defaultDialog(
                                onCancel: () {},
                                onConfirm: () {
                                  controller.deleteCategory(
                                    controller.data[index].categoriesId
                                        .toString(),
                                    controller.data[index].categoriesImage!,
                                  );
                                  Get.back();
                                },
                                title: "Warning",
                                middleText:
                                    "Are you sure to delete this categories",
                              );
                              controller.update();
                            },
                            icon: Icon(Icons.delete),
                          ),
                          title: Text(controller.data[index].categoriesName!),
                          subtitle: Text(
                            controller.data[index].categoriesDatetime!,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        )),
      ),
    );
  }
}
