import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:get/get.dart';

class Mybinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
  }
}
