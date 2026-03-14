// ignore_for_file: strict_top_level_inference

import 'package:get/get.dart';

abstract class NavigationController extends GetxController {
  changePage(int currentPage);
}

class NavigationControllerImp extends NavigationController {
  int currentPage = 0;
  @override
  changePage(int index) {
    currentPage = index;
    update();
  }
}
