import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class detailsOrdersData {
  Crud crud;

  detailsOrdersData(this.crud);

  getData(String ordersid) async {
    var response = await crud.postData(Applink.details, {"id": ordersid});
    return response.fold((l) => l, (r) => r);
  }
}
