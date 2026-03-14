import 'package:admin_e_commerce_app/controller/items/viewitems_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class ViewItemsscreen extends StatelessWidget {
  const ViewItemsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ViewitemsControllerImp());
    return Scaffold(
      appBar: AppBar(title: Text("View Items")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoute.additems);
        },
        child: Icon(Icons.add),
      ),
      body: GetBuilder<ViewitemsControllerImp>(
        builder: ((controller) => HandelingDataView(
          statusRequest: controller.statusRequest,
          widget: Container(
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
                          "${Applink.imageItems}/${controller.data[index].itemsImage}",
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
                                // controller.deleteCategory(
                                //   controller.data[index].categoriesId
                                //       .toString(),
                                //   controller.data[index].categoriesImage!,
                                // );
                                // Get.back();
                              },
                              title: "Warning",
                              middleText:
                                  "Are you sure to delete this categories",
                            );
                            controller.update();
                          },
                          icon: Icon(Icons.delete),
                        ),
                        title: Text(controller.data[index].itemsName!),
                        subtitle: Text(controller.data[index].itemsDatetime!),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )),
      ),
    );
  }
}
