import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/transaksi_sukses/official_receipt_card.dart';
import 'package:recycle_skill/components/transaksi_sukses/payout_success_hero_card.dart';
import 'package:recycle_skill/controllers/transaksi_sampah_ctr.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class TransaksiSuksesPage extends StatelessWidget {
  const TransaksiSuksesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TransaksiSampahController controller =
        Get.isRegistered<TransaksiSampahController>()
            ? Get.find<TransaksiSampahController>()
            : Get.put(TransaksiSampahController());
    final WalletController wallet = getOrPutWalletController();

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              ReceiptTopBar(
                onClose: () => Get.offAllNamed(Routes.main_menu),
                onShare: () {
                  Get.snackbar(
                    'Bagikan Struk',
                    'Bukti setor ${controller.receiptId} siap dibagikan.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFF131B2E),
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
                onDownloadPdf: () {
                  Get.snackbar(
                    'Simpan PDF',
                    'Dokumen ${controller.receiptId}.pdf berhasil disimpan.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFF006948),
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
              ),
              const SizedBox(height: 16),
              PayoutSuccessHeroCard(
                formattedTotalPayout:
                    controller.formatRupiah(controller.totalFinalPayout),
                ecoPoints: controller.finalEcoPoints,
              ),
              const SizedBox(height: 16),
              OfficialReceiptCard(
                receiptId: controller.receiptId,
                wasteLines: controller.wasteLines,
                totalActualKg: controller.totalActualKg,
                actualSubtotal: controller.totalActualSubtotal,
                kudusHijauBonus: controller.kudusHijauBonus,
                totalFinalPayout: controller.totalFinalPayout,
                formatRupiah: controller.formatRupiah,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => ReceiptStickyBottomBar(
          walletBalanceText: wallet.formatRupiah(wallet.balance.value),
          onViewWallet: () => Get.toNamed(Routes.mutasi),
        onExchangePoints: () => Get.toNamed(Routes.tukar_hadiah),
        onBackHome: () => Get.offAllNamed(Routes.main_menu),
        onReportIssue: () {
          Get.snackbar(
            'Laporan Selisih',
            'Tim verifikasi DLH Kudus siap membantu untuk transaksi ${controller.receiptId}.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xFF131B2E),
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
          );
        },
        onSavePdf: () {
          Get.snackbar(
            'Simpan Sebagai PDF',
            'Bukti penimbangan sah ${controller.receiptId}.pdf berhasil diunduh.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xFF006948),
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
          );
        },
      ),
      ),
    );
  }
}
