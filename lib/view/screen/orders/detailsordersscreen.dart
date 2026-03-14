import 'package:admin_e_commerce_app/controller/orders/detailsorders_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/view/widget/orders/ordersdetails/addresstable.dart';
import 'package:admin_e_commerce_app/view/widget/orders/ordersdetails/itemstable.dart';
import 'package:admin_e_commerce_app/view/widget/orders/ordersdetails/summarytable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class detailsOrdersScreen extends StatelessWidget {
  const detailsOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DetailsordersControllerImp());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Details"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: GetBuilder<DetailsordersControllerImp>(
          builder: (controller) {
            return HandelingDataView(
              statusRequest: controller.statusRequest,
              widget: SingleChildScrollView(
                child: Column(
                  children: [
                    // ✅ جدول واحد لكل العناصر
                    Itemstable(
                      items: controller.data.map((item) {
                        return {
                          "name": item.itemsName?.toString() ?? "—",
                          "qty": item.itemsCount?.toString() ?? "0",
                          "price": item.itemsPrice?.toString() ?? "0",
                        };
                      }).toList(),
                    ),

                    const SizedBox(height: 12),

                    // ✅ Summary بدون !
                    Summarytable(
                      subtotalprice:
                          controller.ordersmodel.ordersPrice?.toString() ?? "0",
                      shippingprice:
                          controller.ordersmodel.ordersPricedelivery
                              ?.toString() ??
                          "0",
                      discount:
                          controller.ordersmodel.ordersCuppon?.toString() ??
                          "0",
                      totalprice:
                          controller.ordersmodel.ordersTotalprice?.toString() ??
                          "0",
                    ),

                    const SizedBox(height: 12),

                    if (controller.ordersmodel.ordersType == 0)
                      Addresstable(
                        addresscity:
                            controller.ordersmodel.addressCity?.toString() ??
                            "—",
                        addressstreet:
                            controller.ordersmodel.addressStreet?.toString() ??
                            "—",
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
