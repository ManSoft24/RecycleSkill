import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/components/konfirmasi_timbangan/digital_signature_card.dart';
import 'package:recycle_skill/components/konfirmasi_timbangan/real_weighing_comparison_section.dart';
import 'package:recycle_skill/components/konfirmasi_timbangan/weighing_header_and_courier.dart';
import 'package:recycle_skill/controllers/profile_ctr.dart';
import 'package:recycle_skill/controllers/transaksi_sampah_ctr.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class KonfirmasiTimbanganPage extends StatelessWidget {
  const KonfirmasiTimbanganPage({super.key});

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
            WeighingTopHeader(
              transactionId: controller.transactionId,
              onBack: () => Get.back(),
              onHelp: () {
                Get.snackbar(
                  'Bantuan Penimbangan IoT',
                  'Bobot dikirim langsung dari timbangan tera resmi DLH Kudus (±5g).',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: const Color(0xFF131B2E),
                  colorText: Colors.white,
                  margin: const EdgeInsets.all(16),
                  borderRadius: 12,
                );
              },
            ),
            const SizedBox(height: 14),
            const CourierScaleCard(),
            const SizedBox(height: 18),
            RealWeighingComparisonSection(
              wasteLines: controller.wasteLines,
              totalEstimatedKg: controller.totalEstimatedKg,
              totalActualKg: controller.totalActualKg,
              totalSurplusKg: controller.totalSurplusKg,
              kudusHijauBonus: controller.kudusHijauBonus,
              totalEstimatedSaldo: controller.totalEstimatedSaldo,
              totalFinalPayout: controller.totalFinalPayout,
              ecoPoints: controller.finalEcoPoints,
              formatRupiah: controller.formatRupiah,
            ),
            const SizedBox(height: 16),
            Obx(
              () => DigitalSignatureCard(
                strokes: controller.signatureStrokes.toList(),
                isAgreed: controller.isWeighingAgreed.value,
                onPanStart: controller.startSignatureStroke,
                onPanUpdate: controller.appendSignaturePoint,
                onReset: controller.clearSignature,
                onToggleAgreed: controller.toggleWeighingAgreement,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => WeighingStickyBottomBar(
          isAgreed: controller.isWeighingAgreed.value,
          onApprovePayout: () {
            if (!controller.isWeighingAgreed.value) {
              Get.snackbar(
                'Persetujuan Diperlukan',
                'Silakan centang pernyataan persetujuan timbangan terlebih dahulu.',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: const Color(0xFF92400E),
                colorText: Colors.white,
                margin: const EdgeInsets.all(16),
                borderRadius: 12,
              );
              return;
            }
            final wallet = getOrPutWalletController();
            wallet.recordWastePayout(
              amount: controller.totalFinalPayout,
              points: controller.finalEcoPoints,
              weightKg: controller.totalActualKg,
              pointName: controller.pickupPointShortName,
            );
            double points = controller.totalActualKg * 10;
            final level = getOrPutLevelController();
            level.addPoints(points: points.toInt());
            Get.toNamed(Routes.transaksi_sukses);
          },
          onDispute: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                title: const Text(
                  'Ajukan Timbang Ulang?',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                content: const Text(
                  'Permintaan timbang ulang akan dikirim ke petugas Budi Santoso untuk verifikasi ulang di lokasi.',
                  style: TextStyle(fontFamily: 'Jakarta', fontSize: 13),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Batal'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      Get.snackbar(
                        'Timbang Ulang Diajukan',
                        'Petugas sedang melakukan kalibrasi ulang timbangan.',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: const Color(0xFF006948),
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        borderRadius: 12,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: const Text('Kirim Permintaan'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
