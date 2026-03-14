import 'package:admin_e_commerce_app/controller/orders/archiveorder_controller.dart';
import 'package:admin_e_commerce_app/controller/orders/pendingorder_controller.dart';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/data/model/ordersmodel.dart';
import 'package:admin_e_commerce_app/view/widget/orders/dialograting.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class cardOrderList extends GetView<ArchiveorderControllerImp> {
  final ordersModel listdata;
  const cardOrderList({super.key, required this.listdata});

  String _timeAgoSafe(String? date) {
    if (date == null || date.trim().isEmpty) return "-";
    try {
      final d = date.length >= 10 ? date.substring(0, 10) : date;
      return Jiffy.parse(d, pattern: "yyyy-MM-dd").fromNow();
    } catch (_) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    final timeAgo = _timeAgoSafe(listdata.ordersDatetime);
    Get.put(ArchiveorderControllerImp());
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Order number: ${listdata.ordersId ?? '-'}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  timeAgo,
                  style: TextStyle(
                    color: colorApp.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(),

            /// Order Info
            Text(
              "Order type: ${controller.printTypeOrder(listdata.ordersType ?? '')}",
            ),
            Text("Order price: ${listdata.ordersPrice ?? 0} \$"),
            Text("Delivery price: ${listdata.ordersPricedelivery ?? 0} \$"),
            Text(
              "Payment Method: ${controller.printMethodType(listdata.ordersPaymentmethod ?? '')}",
            ),
            Text(
              "Order status: ${controller.printOrderStatus(listdata.ordersStatus ?? '')}",
            ), // استخدم دالة مناسبة

            const Divider(),

            /// Total Price
            Text(
              "Total Price: ${listdata.ordersTotalprice ?? 0} \$",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: colorApp.primary,
              ),
            ),
            const SizedBox(height: 10),

            /// Buttons Row
            Row(
              children: [
                Expanded(
                  child: MaterialButton(
                    onPressed: () {
                      Get.toNamed(
                        AppRoute.ordersdetails,
                        arguments: {"ordersModel": listdata},
                      );
                    },
                    color: colorApp.second,
                    textColor: colorApp.white,
                    child: const Text("Details"),
                  ),
                ),
                const SizedBox(width: 8),

                /// Rating button
                if ((listdata.ordersRating ?? "0") != "0")
                  Expanded(
                    child: MaterialButton(
                      onPressed: () {
                        showDilaogRating(
                          context,
                          listdata.ordersId?.toString() ?? "-",
                        );
                      },
                      color: colorApp.second,
                      textColor: colorApp.white,
                      child: const Text("Rating"),
                    ),
                  ),

                /// Delete button
                if ((listdata.ordersStatus ?? "") == "0") ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: MaterialButton(
                      onPressed: () {
                        controller.approveOrders(
                          listdata.ordersUser ?? "",
                          listdata.ordersId ?? "",
                        );
                      },
                      color: colorApp.second,
                      textColor: colorApp.white,
                      child: const Text("Approve"),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
