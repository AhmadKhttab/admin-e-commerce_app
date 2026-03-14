class Applink {
  // ======== SERVER ============
  static const String servername = "http://10.0.2.2/e-commerce_app";
  // "https://agc-company.info/test_k/e-commerce_app/";

  // ======== Admin ============
  static const String AdminAuth = '$servername/admin/auth';
  static const String signin = '$AdminAuth/signin.php';

  // ======== Admin ORDERS ============
  static const String AdminOrders = '$servername/admin/orders';
  static const String approve = '$AdminOrders/approve.php';
  static const String prepare = '$AdminOrders/prepare.php';
  static const String viewaccepted = '$AdminOrders/viewaccepted.php';
  static const String viewpending = '$AdminOrders/viewpending.php';
  static const String archive = '$AdminOrders/archive.php';
  static const String details = '$AdminOrders/details.php';

  // ======== Admin CATEGORIES ============
  static const String AdminCategories = '$servername/admin/categories';
  static const String addcat = '$AdminCategories/add.php';
  static const String viewcat = '$AdminCategories/view.php';
  static const String editcat = '$AdminCategories/edit.php';
  static const String deletecat = '$AdminCategories/delete.php';

  // ======== Admin ITEMS ============
  static const String AdminItems = '$servername/admin/items';
  static const String additems = '$AdminItems/add.php';
  static const String viewitems = '$AdminItems/view.php';
  static const String edititems = '$AdminItems/edit.php';
  static const String deleteitems = '$AdminItems/delete.php';

  // ======== IMAGE ============
  static const String upload = '$servername/upload';
  static const String imageCategories = '$upload/categories';
  static const String imageItems = '$upload/items';
}
