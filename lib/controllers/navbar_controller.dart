import 'package:belajar_flutter1/menu/history_page.dart';
import 'package:belajar_flutter1/menu/profil_page.dart';
import 'package:belajar_flutter1/menu/home_page.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:belajar_flutter1/models/nav_menu_models.dart';

class NavbarControllerX extends GetxController {
  var selectedIndex = 0.obs;

  final List<NavMenuModels> menuItems = [
    NavMenuModels(title: "Home", icon: Icons.dashboard),
    NavMenuModels(title: "History", icon: Icons.people),
    NavMenuModels(title: "Profile", icon: Icons.person),
  ];

  final List<Widget> pages = [
     HomePage(),
     HistoryPage(),
     ProfilPage(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
    Get.back();
  }
}

