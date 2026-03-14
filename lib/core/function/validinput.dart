import 'package:get/get.dart';

validInpt(String value, String type, int min, int max) {
  if (value.isEmpty) {
    return '56'.tr;
  }
  if (type == 'username') {
    if (!GetUtils.isUsername(value)) {
      return ('53'.tr);
    }
  } else if (type == 'email') {
    if (!GetUtils.isEmail(value)) {
      return '54'.tr;
    }
  } else if (type == 'phone') {
    if (!GetUtils.isPhoneNumber(value)) {
      return '55'.tr;
    }
  }

  if (value.length < min) {
    return "Must be at least $min char";
  }
  if (value.length > max) {
    return "Must be at least $max char";
  }

  return null;
}
