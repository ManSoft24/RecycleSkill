import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/app_interactive_sheets.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/components/lacak_penjemputan/courier_profile_card.dart';
import 'package:recycle_skill/components/lacak_penjemputan/journey_progress_card.dart';
import 'package:recycle_skill/components/lacak_penjemputan/lacak_sticky_bottom_bar.dart';
import 'package:recycle_skill/components/lacak_penjemputan/live_tracking_map_card.dart';
import 'package:recycle_skill/controllers/transaksi_sampah_ctr.dart';
import 'package:recycle_skill/routes.dart';

class LacakPenjemputanPage extends StatelessWidget {
  const LacakPenjemputanPage({super.key});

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
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => LacakSubHeader(
                transactionId: controller.transactionId,
                isArrived: controller.isCourierArrived.value,
              ),
            ),
            const SizedBox(height: 14),
            Obx(
              () => LiveTrackingMapCard(
                etaMinutes: controller.etaMinutes.value,
                remainingMeters: controller.remainingMeters.value,
                onShareLocation: () {
                  Get.snackbar(
                    'Bagikan Lokasi',
                    'Tautan pelacakan ${controller.transactionId} disalin.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFF131B2E),
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
                onRecenter: () {
                  Get.snackbar(
                    'Peta Dipusatkan',
                    'Menampilkan posisi terkini Budi Santoso di Jl. Rahtawu.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFF006948),
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            CourierProfileCard(
              onCallCourier: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    title: const Text(
                      'Hubungi Budi Santoso',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    content: const Text(
                      'Kurir Mitra Resmi DLH Gebog (KRG-042)\nNomor: 0812-2840-4819\nMotor Listrik Kargo • K 4819 BT',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Tutup'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          showCourierChatSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006948),
                          foregroundColor: Colors.white,
                          elevation: 0,
                        ),
                        child: const Text('Kirim Pesan'),
                      ),
                    ],
                  ),
                );
              },
              onMessageCourier: () => showCourierChatSheet(context),
            ),
            const SizedBox(height: 14),
            Obx(
              () => JourneyProgressCard(
                isArrived: controller.isCourierArrived.value,
                onProceedToWeighing: () {
                  controller.markCourierArrived();
                  Get.toNamed(Routes.konfirmasi_timbangan);
                },
              ),
            ),
            const SizedBox(height: 14),
            PickupWasteSummaryCard(
              wasteLines: controller.wasteLines,
              totalEstimatedKg: controller.totalEstimatedKg,
              formattedEstimatedSaldo:
                  controller.formatRupiah(controller.totalEstimatedSaldo),
            ),
          ],
        ),
      ),
      bottomNavigationBar: LacakStickyBottomBar(
        onOpenMaps: () {
          Get.snackbar(
            'Petunjuk Arah',
            'Membuka rute navigasi menuju ${controller.pickupPointShortName}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xFF006948),
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
          );
        },
        onCancelOrReschedule: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: const Text(
                'Jadwalkan Ulang Penjemputan?',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              content: const Text(
                'Anda dapat mengubah jadwal atau kembali memilih titik penjemputan di Gebog.',
                style: TextStyle(fontFamily: 'Jakarta', fontSize: 13),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text(
                    'Tetap Lanjut',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    Get.until((route) =>
                        route.settings.name == Routes.tiket_pickup ||
                        route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  child: const Text(
                    'Ubah Jadwal',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
