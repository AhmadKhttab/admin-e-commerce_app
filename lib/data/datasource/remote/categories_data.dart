// ignore_for_file: strict_top_level_inference

import 'dart:io';

import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);
  getData() async {
    var response = await crud.postData(Applink.viewcat, {});
    return response.fold((l) => l, (r) => r);
  }

  addData(Map data, File file) async {
    var response = await crud.addRequestWithImageOne(
      Applink.addcat,
      data,
      file,
    );
    return response.fold((l) => l, (r) => r);
  }

  editData(Map data) async {
    var response = await crud.postData(Applink.editcat, data);
    return response.fold((l) => l, (r) => r);
  }

  deleteData(Map data) async {
    var response = await crud.postData(Applink.deletecat, data);
    return response.fold((l) => l, (r) => r);
  }
}
