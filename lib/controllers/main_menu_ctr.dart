import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:recycle_skill/menus/home_pages.dart';
import 'package:recycle_skill/menus/profile_pages.dart';
import 'package:recycle_skill/pages/peta_penjemputan_page.dart';
import 'package:recycle_skill/pages/tukar_sampah_page.dart';
import 'package:recycle_skill/pages/wallets/mutasi_pages.dart';

class MainMenuControllers extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changePage(int index) {
    selectedIndex.value = index;
  }

  List<Widget> listPage = [
    HomePage(),
    const TukarSampahPage(isEmbedded: true),
    const PetaPenjemputanPage(isEmbedded: true),
    const MutasiPages(isEmbedded: true),
    ProfilePages(),
  ];
}
