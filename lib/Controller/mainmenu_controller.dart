import 'package:janitrapas_14/Menu/feat.dart';
import 'package:janitrapas_14/Menu/home.dart';
import 'package:janitrapas_14/Menu/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainmenuController extends GetxController{

  final RxInt selectedIndex = 0.obs; //pertama di run

  void changePage(int index){ //dipanggil klik
  selectedIndex.value = index;
  }

  //list of page inside menu 
  List<Widget> listPages = [HomePage(), FeatPage(), ProfilePage()];
}