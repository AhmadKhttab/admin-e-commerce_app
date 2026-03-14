// ignore_for_file: non_constant_identifier_names

import 'package:admin_e_commerce_app/view/screen/orders/archiveordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/pendingordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orderscreen.dart';
import 'package:admin_e_commerce_app/view/screen/homescreen.dart';
import 'package:flutter/cupertino.dart';

class listApp {
  List<IconData> Icons = [CupertinoIcons.home, CupertinoIcons.shopping_cart];
  List<Widget> pages = [orderPendingscreen(), archiveOrdersScreen()];
}
