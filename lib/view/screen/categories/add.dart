import 'package:admin_e_commerce_app/controller/categories/add_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/function/validinput.dart';
import 'package:admin_e_commerce_app/core/shared/customtextformglobal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCategories extends StatelessWidget {
  const AddCategories({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddcategoriesControllerImp());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Add Category"),
        centerTitle: true,
        elevation: 0,
      ),
      body: GetBuilder<AddcategoriesControllerImp>(
        builder: (controller) => HandelingDataView(
          statusRequest: controller.statusRequest,
          widget: Form(
            key: controller.formstate,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  "Create New Category",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Fill the information below",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 25),

                /// Image Picker
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      /// عرض الصورة بعد اختيارها
                      controller.file == null
                          ? const Icon(
                              Icons.cloud_upload_outlined,
                              size: 60,
                              color: Colors.grey,
                            )
                          : Image.file(
                              controller.file!,
                              height: 140,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),

                      const SizedBox(height: 10),

                      const Text(
                        "Upload Category Image",
                        style: TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorApp.second,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          controller.chooseImage();
                        },
                        icon: Icon(
                          Icons.image,
                          color: colorApp.primary,
                          size: 20,
                        ),
                        label: Text(
                          "Choose Image",
                          style: TextStyle(color: colorApp.white),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// Form
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        /// Category Name
                        Customtextformglobal(
                          hintText: "Category name",
                          labelText: "Category name",
                          suffixIcon: Icons.category,
                          mycontroller: controller.name,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 15),

                        /// Category Arabic Name
                        Customtextformglobal(
                          hintText: "Category name (Arabic)",
                          labelText: "Category name (Arabic)",
                          suffixIcon: Icons.language,
                          mycontroller: controller.namear,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 25),

                        /// Add Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colorApp.primary,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              if (controller.formstate.currentState!
                                  .validate()) {
                                controller.addData();
                              }
                            },
                            child: Text(
                              "Add Category",
                              style: TextStyle(
                                fontSize: 16,
                                color: colorApp.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
