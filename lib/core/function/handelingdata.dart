import 'package:admin_e_commerce_app/core/class/statusrequest.dart';

StatusRequest handelingData(response) {
  if (response is StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
