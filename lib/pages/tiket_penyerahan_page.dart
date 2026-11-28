import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/components/tiket_penyerahan/recycleskill_pass_card.dart';
import 'package:recycle_skill/components/tiket_penyerahan/ticket_hero_header.dart';
import 'package:recycle_skill/components/tiket_penyerahan/ticket_pickup_details_section.dart';
import 'package:recycle_skill/components/tiket_penyerahan/ticket_sticky_bottom_bar.dart';
import 'package:recycle_skill/components/tiket_penyerahan/ticket_tracking_and_sim_section.dart';
import 'package:recycle_skill/controllers/transaksi_sampah_ctr.dart';
import 'package:recycle_skill/routes.dart';

class TiketPenyerahanPage extends StatelessWidget {
  const TiketPenyerahanPage({super.key});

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
            TicketHeroHeader(transactionId: controller.transactionId),
            const SizedBox(height: 16),
            RecycleSkillPassCard(
              referenceNumber: controller.transactionId,
              onZoomQr: () {
                showDialog(
                  context: context,
                  builder: (_) => RecycleQrDialog(
                    referenceNumber: controller.transactionId,
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            TicketPickupDetailsSection(
              dateText: controller.pickupDateFull,
              timeRange: controller.pickupTimeRange,
              pickupPointShort: controller.pickupPointShortName,
              pickupAddress: controller.pickupAddress,
              totalEstimatedKg: controller.totalEstimatedKg,
              itemCount: controller.wasteLines.length,
              formattedEstimatedSaldo:
                  controller.formatRupiah(controller.totalEstimatedSaldo),
            ),
            const SizedBox(height: 14),
            Obx(
              () => TicketTrackingAndSimSection(
                wasteLines: controller.wasteLines,
                totalActualKg: controller.totalActualKg,
                totalSurplusKg: controller.totalSurplusKg,
                formattedActualTotal:
                    controller.formatRupiah(controller.totalActualSubtotal),
                isSimulationExpanded: controller.isSimulationExpanded.value,
                onToggleSimulation: controller.toggleSimulation,
                formatRupiah: controller.formatRupiah,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: TicketStickyBottomBar(
        onOpenTracking: () => Get.toNamed(Routes.lacak_penjemputan),
        onBackHome: () => Get.offAllNamed(Routes.main_menu),
      ),
    );
  }
}
