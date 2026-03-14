import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/middleware/mymiddleware.dart';
import 'package:admin_e_commerce_app/view/screen/auth/signin.dart';
import 'package:admin_e_commerce_app/view/screen/categories/add.dart';
import 'package:admin_e_commerce_app/view/screen/categories/edit.dart';
import 'package:admin_e_commerce_app/view/screen/categories/view.dart';
import 'package:admin_e_commerce_app/view/screen/items/add_itemsscreen.dart';
import 'package:admin_e_commerce_app/view/screen/items/view_itemsscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/detailsordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/pendingordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orderscreen.dart';
import 'package:admin_e_commerce_app/view/screen/navigationscreen.dart';
import 'package:admin_e_commerce_app/view/screen/homescreen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? getPages = [
  GetPage(name: '/', page: () => SigninScreen(), middlewares: [Mymiddleware()]),
  GetPage(name: AppRoute.navigation, page: () => Navigation()),
  GetPage(name: AppRoute.homescreen, page: () => Homescreen()),
  // GetPage(name: AppRoute.secscreen, page: () => Homescreen()),

  // CATEGORIES
  GetPage(name: AppRoute.viewcategories, page: () => viewCategories()),
  GetPage(name: AppRoute.addcategories, page: () => AddCategories()),
  GetPage(name: AppRoute.editcategories, page: () => editCategories()),
  // ITEMS
  GetPage(name: AppRoute.viewitems, page: () => ViewItemsscreen()),
  GetPage(name: AppRoute.additems, page: () => AddItemsscreen()),
  // ORDERS
  GetPage(name: AppRoute.orderspending, page: () => orderPendingscreen()),
  GetPage(name: AppRoute.ordersdetails, page: () => detailsOrdersScreen()),
  // GetPage(name: AppRoute.ordersarchive, page: () => AddItemsscreen()),
  // GetPage(name: AppRoute.ordersdetails, page: () => ViewItemsscreen()),
];
