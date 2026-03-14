// ignore_for_file: strict_top_level_inference

import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class SigninData {
  Crud crud;
  SigninData(this.crud);
  postData(String email, String password) async {
    var response = await crud.postData(Applink.signin, {
      'email': email,
      'password': password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
