// ignore_for_file: camel_case_types

import 'package:admin_e_commerce_app/core/localization/changelocal.dart';
import 'package:admin_e_commerce_app/core/localization/translation.dart';
import 'package:admin_e_commerce_app/core/services/services.dart';
import 'package:admin_e_commerce_app/mybinding.dart';
import 'package:admin_e_commerce_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(e_commerce_admin_app());
}

class e_commerce_admin_app extends StatelessWidget {
  const e_commerce_admin_app({super.key});

  @override
  Widget build(BuildContext context) {
    localController controller = Get.put(localController());
    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      initialBinding: Mybinding(),
      locale: controller.language,
      getPages: getPages,
      theme: controller.appTheme,
    );
  }
}
