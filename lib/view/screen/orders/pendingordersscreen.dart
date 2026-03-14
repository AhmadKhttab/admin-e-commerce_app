import 'package:admin_e_commerce_app/controller/orders/pendingorder_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/view/widget/orders/cardorderlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class orderPendingscreen extends StatelessWidget {
  const orderPendingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PendingordersControllerImp());
    return Scaffold(
      appBar: AppBar(title: Text('Orders')),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<PendingordersControllerImp>(
          builder: (controller) => ListView.builder(
            itemCount: controller.data.length,
            itemBuilder: (context, index) => HandelingDataView(
              statusRequest: controller.statusRequest,
              widget: cardOrderList(listdata: controller.data[index]),
            ),
          ),
        ),
      ),
    );
  }
}
