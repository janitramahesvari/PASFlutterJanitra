import 'package:janitrapas_14/Pages/mainmenu_page.dart';
import 'package:janitrapas_14/Pages/Login_clonepage.dart';
import 'package:janitrapas_14/Pages/transaksi_page.dart';
import 'package:get/get.dart';

class Routes {
  // list variable nama halaman
  static const String mainMenu = "/main_menu";
  static const String login = "/login";
  static const String transaksi = "/transaksi";

  // other pages here
  static final myPages = [
    GetPage(name: mainMenu, page: () => MainmenuPage()),
    GetPage(name: login, page: () => LoginClonePage()),
    GetPage(name: transaksi, page: () => TransaksiPage()),
  ];
}