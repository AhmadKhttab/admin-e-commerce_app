import 'package:admin_e_commerce_app/controller/items/additems_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/function/validinput.dart';
import 'package:admin_e_commerce_app/core/shared/customdropdownsearch.dart';
import 'package:admin_e_commerce_app/core/shared/customtextformglobal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddItemsscreen extends StatelessWidget {
  const AddItemsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdditemsControllerImp());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Add Items"),
        centerTitle: true,
        elevation: 0,
      ),
      body: GetBuilder<AdditemsControllerImp>(
        builder: (controller) => HandelingDataView(
          statusRequest: controller.statusRequest,
          widget: Form(
            key: controller.formstate,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              children: [
                const Text(
                  "Create New Items",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Fill the information below",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 28),

                /// Image Picker
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      controller.file == null
                          ? const Icon(
                              Icons.cloud_upload_rounded,
                              size: 65,
                              color: Colors.grey,
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                controller.file!,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                      const SizedBox(height: 12),

                      const Text(
                        "Upload Items Image",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 14),

                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorApp.second,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          controller.showOptionImage();
                        },
                        icon: Icon(
                          Icons.photo_library_outlined,
                          color: colorApp.primary,
                        ),
                        label: Text(
                          "Choose Image",
                          style: TextStyle(
                            color: colorApp.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// Form Card
                Card(
                  elevation: 4,
                  shadowColor: Colors.black12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 22,
                    ),
                    child: Column(
                      children: [
                        /// Name
                        Customtextformglobal(
                          hintText: "Items name",
                          labelText: "Items name",
                          suffixIcon: Icons.inventory_2_outlined,
                          mycontroller: controller.name,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 18),

                        /// Arabic Name
                        Customtextformglobal(
                          hintText: "Items name (Arabic)",
                          labelText: "Items name (Arabic)",
                          suffixIcon: Icons.inventory_2_outlined,
                          mycontroller: controller.namear,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 18),

                        /// Description
                        Customtextformglobal(
                          hintText: "Items description",
                          labelText: "Items description",
                          suffixIcon: Icons.description_outlined,
                          mycontroller: controller.desc,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 18),

                        /// Description Arabic
                        Customtextformglobal(
                          hintText: "Items description (Arabic)",
                          labelText: "Items description (Arabic)",
                          suffixIcon: Icons.article_outlined,
                          mycontroller: controller.descar,
                          validator: (val) {
                            return validInpt(val!, "", 5, 30);
                          },
                        ),

                        const SizedBox(height: 18),

                        /// Count
                        Customtextformglobal(
                          hintText: "Items count",
                          labelText: "Items count",
                          suffixIcon: Icons.numbers_outlined,
                          mycontroller: controller.count,
                          keyboardType: TextInputType.numberWithOptions(),
                          validator: (val) {
                            return validInpt(val!, "", 1, 5);
                          },
                        ),

                        const SizedBox(height: 18),

                        /// Price
                        Customtextformglobal(
                          hintText: "Items price",
                          labelText: "Items price",
                          suffixIcon: Icons.attach_money_outlined,
                          mycontroller: controller.price,
                          keyboardType: TextInputType.numberWithOptions(),
                          validator: (val) {
                            return validInpt(val!, "", 1, 4);
                          },
                        ),
                        const SizedBox(height: 18),

                        /// Price
                        Customtextformglobal(
                          hintText: "Items discount",
                          labelText: "Items discount",
                          suffixIcon: Icons.attach_money_outlined,
                          mycontroller: controller.discount,
                          keyboardType: TextInputType.numberWithOptions(),
                          validator: (val) {
                            return validInpt(val!, "", 1, 5);
                          },
                        ),

                        const SizedBox(height: 22),

                        /// Category Dropdown
                        Customdropdownsearch(
                          title: "Choose Categories",
                          listdata: controller.dropdownlist,
                          dropdownSelectedName: controller.catname!,
                          dropdownSelectedId: controller.catid!,
                        ),

                        const SizedBox(height: 28),

                        /// Add Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colorApp.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              if (controller.formstate.currentState!
                                  .validate()) {
                                controller.addData();
                              }
                            },
                            icon: Icon(
                              Icons.add_box_outlined,
                              color: colorApp.white,
                            ),
                            label: Text(
                              "Add Items",
                              style: TextStyle(
                                fontSize: 16,
                                color: colorApp.white,
                                fontWeight: FontWeight.w600,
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
