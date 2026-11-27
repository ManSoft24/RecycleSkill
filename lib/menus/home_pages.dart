import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/components/home_page/article_tip_card.dart';
import 'package:recycle_skill/components/home_page/hero_banner.dart';
import 'package:recycle_skill/components/home_page/location_header.dart';
import 'package:recycle_skill/components/home_page/marketplace_catalog.dart';
import 'package:recycle_skill/components/home_page/next_pickup_card.dart';
import 'package:recycle_skill/components/home_page/promo_action_card.dart';
import 'package:recycle_skill/components/home_page/quick_action_grid.dart';
import 'package:recycle_skill/components/home_page/section_header.dart';
import 'package:recycle_skill/components/home_page/waste_price_grid.dart';
import 'package:recycle_skill/controllers/home_ctr.dart';
import 'package:recycle_skill/routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => Get.toNamed(Routes.peta),
              child: const LocationHeader(),
            ),
            const SizedBox(height: 16),
            HeroBanner(banners: controller.heroBanners),
            const SizedBox(height: 20),
            QuickActionGrid(
              items: controller.quickActions,
              onItemTap: (item) {
                if (item.label == 'Tukar Sampah') {
                  Get.toNamed(Routes.tukar_sampah);
                } else if (item.label == 'Pickup Point') {
                  Get.toNamed(Routes.tiket_pickup);
                } else if (item.label == 'Marketplace') {
                  Get.toNamed(Routes.tukar_hadiah);
                } else if (item.label == 'Aktivitas') {
                  Get.toNamed(Routes.riwayat_transaksi);
                }
              },
            ),
            const SizedBox(height: 22),
            PromoActionCard(
              onButtonTap: () => Get.toNamed(Routes.tukar_sampah),
            ),
            const SizedBox(height: 24),
            NextPickupCard(
              onCtaTap: () => Get.toNamed(Routes.tiket_penyerahan),
            ),
            const SizedBox(height: 24),
            WastePriceGrid(
              items: controller.wastePrices,
              onItemTap: (_) => Get.toNamed(Routes.tukar_sampah),
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Belanja Pakai Saldo Sampah',
              actionLabel: 'Lihat Semua',
              onActionTap: () => Get.toNamed(Routes.tukar_hadiah),
            ),
            const SizedBox(height: 12),
            MarketplaceCatalog(
              products: controller.marketplaceProducts,
              onProductTap: (_) => Get.toNamed(Routes.tukar_hadiah),
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Tips Daur Ulang',
              actionLabel: 'Edukasi Warga',
              onActionTap: () => Get.toNamed(Routes.kursus),
            ),
            const SizedBox(height: 12),
            ArticleTipCard(
              imagePath: 'image/kursus_kriya.png',
              onTap: () => Get.toNamed(Routes.kursus),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
