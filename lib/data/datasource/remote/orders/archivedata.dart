import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class archiveData {
  Crud crud;

  archiveData(this.crud);
  getData() async {
    var response = await crud.postData(Applink.archive, {});
    return response.fold((l) => l, (r) => r);
  }
}
