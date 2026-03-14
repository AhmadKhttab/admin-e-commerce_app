import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:get/get.dart';

translationData(columnAr, columnEn) {
  MyServices myServices = Get.find();
  if (myServices.sharedPreferences.getString('lang') == 'en') {
    return columnEn;
  } else {
    return columnAr;
  }
}
