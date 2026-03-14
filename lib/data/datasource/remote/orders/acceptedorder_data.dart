import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class AcceptedorderData {
  Crud crud;

  AcceptedorderData(this.crud);

  getData() async {
    var response = await crud.postData(Applink.viewaccepted, {});
    return response.fold((l) => l, (r) => r);
  }

  donePrepare(String userid, String orderid, String ordertype) async {
    var response = await crud.postData(Applink.prepare, {
      "userid": userid,
      "orderid": orderid,
      "ordertype": ordertype,
    });
    return response.fold((l) => l, (r) => r);
  }
}
