// ignore_for_file: strict_top_level_inference

import 'dart:io';

import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);
  getData() async {
    var response = await crud.postData(Applink.viewitems, {});
    return response.fold((l) => l, (r) => r);
  }

  addData(Map data, File file) async {
    var response = await crud.addRequestWithImageOne(
      Applink.additems,
      data,
      file,
    );
    return response.fold((l) => l, (r) => r);
  }

  editData(Map data, File file) async {
    var response = await crud.addRequestWithImageOne(
      Applink.edititems,
      data,
      file,
    );
    return response.fold((l) => l, (r) => r);
  }

  deleteData(Map data) async {
    var response = await crud.postData(Applink.deleteitems, data);
    return response.fold((l) => l, (r) => r);
  }
}
