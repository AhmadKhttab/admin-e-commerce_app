import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class PendingordersData {
  Crud crud;

  PendingordersData(this.crud);

  getData() async {
    var response = await crud.postData(Applink.viewpending, {});
    return response.fold((l) => l, (r) => r);
  }

  approveOrders(String usersid, String ordersid) async {
    var response = await crud.postData(Applink.approve, {
      "userid": usersid,
      "orderid": ordersid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
