import 'package:admin_e_commerce_app/controller/orders/acceptedorder_controller.dart';
import 'package:admin_e_commerce_app/controller/orders/archiveorder_controller.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:jiffy/jiffy.dart';

class Acceptedcardorderlist extends GetView<acceptedOrderControllerImp> {
  final ordersModel listdata;
  const Acceptedcardorderlist({super.key, required this.listdata});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Order nubmer : ${listdata.ordersId}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  Jiffy.parse(
                    listdata.ordersDatetime!,
                    pattern: "yyyy-MM-dd",
                  ).fromNow(),
                  style: TextStyle(
                    color: colorApp.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Divider(),
            Text(
              "order type : ${controller.printTypeOrder(listdata.ordersType!)}",
            ),
            Text("order price : ${listdata.ordersPrice} \$"),
            Text("Delivery price : ${listdata.ordersPricedelivery} \$"),
            Text(
              "Payment Method : ${controller.printMethodType(listdata.ordersPaymentmethod!)}",
            ),
            Text(
              "Order status : ${controller.printMethodType(listdata.ordersStatus!)}",
            ),
            Divider(),
            Row(
              children: [
                Text(
                  "Total Price : 20 \$ ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colorApp.primary,
                  ),
                ),
                Spacer(),
                MaterialButton(
                  onPressed: () {
                    // Get.toNamed(
                    //   AppRoute.,
                    //   arguments: {"ordersModel": listdata},
                    // );
                  },
                  color: colorApp.second,
                  textColor: colorApp.white,
                  child: Text("Details"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
