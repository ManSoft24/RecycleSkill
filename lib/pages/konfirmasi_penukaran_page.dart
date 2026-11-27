import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/components/konfirmasi_penukaran/konfirmasi_sticky_bottom_bar.dart';
import 'package:recycle_skill/components/konfirmasi_penukaran/pickup_schedule_summary_card.dart';
import 'package:recycle_skill/components/konfirmasi_penukaran/waste_summary_list_card.dart';
import 'package:recycle_skill/components/konfirmasi_penukaran/weighing_notice_banner.dart';
import 'package:recycle_skill/components/tiket_pickup/stepper_progress_header.dart';
import 'package:recycle_skill/controllers/transaksi_sampah_ctr.dart';
import 'package:recycle_skill/routes.dart';

class KonfirmasiPenukaranPage extends StatelessWidget {
  const KonfirmasiPenukaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TransaksiSampahController controller =
        Get.isRegistered<TransaksiSampahController>()
            ? Get.find<TransaksiSampahController>()
            : Get.put(TransaksiSampahController());

    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: const Color(0xFFFAF8FF),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StepperProgressHeader(
              stepText: 'LANGKAH 3 DARI 3 • KONFIRMASI AKHIR',
              percentageText: '100% Siap',
              progress: 1.0,
            ),
            const SizedBox(height: 16),
            const Text(
              'Ringkasan Penukaran Sampah',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Periksa jenis sampah, estimasi berat, dan lokasi pickup sebelum konfirmasi.',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 13,
                color: Color(0xFF475569),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            WasteSummaryListCard(
              items: controller.wasteLines,
              totalEstimatedKg: controller.totalEstimatedKg,
              formattedTotalSaldo:
                  controller.formatRupiah(controller.totalEstimatedSaldo),
              totalPoints: controller.totalEstimatedPoints,
              formatRupiah: controller.formatRupiah,
            ),
            const SizedBox(height: 14),
            PickupScheduleSummaryCard(
              pointName: controller.pickupPointName,
              address: controller.pickupAddress,
              dateText: controller.pickupDateFull,
              timeRange: controller.pickupTimeRange,
            ),
            const SizedBox(height: 14),
            const WeighingNoticeBanner(),
            const SizedBox(height: 14),
            const HandoverSopCard(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => KonfirmasiStickyBottomBar(
          isAgreed: controller.isTermsAgreed.value,
          onToggleAgreed: controller.toggleTerms,
          onSubmit: () {
            if (!controller.isTermsAgreed.value) {
              Get.snackbar(
                'Persetujuan Diperlukan',
                'Silakan centang syarat & ketentuan terlebih dahulu.',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: const Color(0xFF92400E),
                colorText: Colors.white,
                margin: const EdgeInsets.all(16),
                borderRadius: 12,
              );
              return;
            }
            Get.toNamed(Routes.tiket_penyerahan);
          },
          onEditWaste: () {
            if (Get.previousRoute == Routes.tiket_pickup) {
              Get.until((route) =>
                  route.settings.name == Routes.tukar_sampah || route.isFirst);
            } else {
              Get.back();
            }
          },
        ),
      ),
    );
  }
}
