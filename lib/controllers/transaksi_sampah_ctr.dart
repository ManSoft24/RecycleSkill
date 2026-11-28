import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/tiket_pickup_ctr.dart';
import 'package:recycle_skill/controllers/tukar_sampah_ctr.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class TransaksiSampahController extends GetxController {
  // Reference identifiers
  final String transactionId = '#RCY-GBG-20261015-089';
  final String receiptId = '#RCY-TRX-20261015-089-CW';

  // Step 3: Confirmation state
  final RxBool isTermsAgreed = true.obs;

  // Step 4: Ticket handover state
  final RxBool isSimulationExpanded = true.obs;

  // Step 5: Live tracking state
  final RxBool isCourierArrived = false.obs;
  final RxInt etaMinutes = 4.obs;
  final RxInt remainingMeters = 650.obs;

  // Step 6: Weighing confirmation & digital signature state
  final RxBool isWeighingAgreed = true.obs;
  final RxList<List<Offset>> signatureStrokes = <List<Offset>>[].obs;

  // Fallback default lines matching Figcraft design when opened standalone
  static const List<WasteSummaryLine> _defaultLines = [
    WasteSummaryLine(
      id: 'pet_bening',
      name: 'Botol Plastik PET Bening',
      shortName: 'Botol PET',
      category: 'Plastik',
      estimatedKg: 3.0,
      actualKg: 3.2,
      pricePerKg: 4500,
      points: 10,
      icon: Icons.local_drink_outlined,
      iconBgColor: Color(0xFFDFF7EC),
      iconColor: Color(0xFF006948),
    ),
    WasteSummaryLine(
      id: 'kardus_tebal',
      name: 'Kardus Box Cokelat Tebal',
      shortName: 'Kardus Box',
      category: 'Kertas & Kardus',
      estimatedKg: 5.0,
      actualKg: 5.5,
      pricePerKg: 2800,
      points: 15,
      icon: Icons.inventory_2_outlined,
      iconBgColor: Color(0xFFFEF0D9),
      iconColor: Color(0xFFB45309),
    ),
    WasteSummaryLine(
      id: 'kaleng_alu',
      name: 'Kaleng Minuman Aluminium',
      shortName: 'Aluminium',
      category: 'Logam & Kaleng',
      estimatedKg: 1.5,
      actualKg: 1.8,
      pricePerKg: 14000,
      points: 20,
      icon: Icons.takeout_dining_outlined,
      iconBgColor: Color(0xFFE0F2FE),
      iconColor: Color(0xFF0369A1),
    ),
  ];

  /// Builds live waste summary lines from TukarSampahController if registered,
  /// otherwise uses Figcraft reference defaults.
  List<WasteSummaryLine> get wasteLines {
    if (Get.isRegistered<TukarSampahController>()) {
      final wasteCtr = Get.find<TukarSampahController>();
      if (wasteCtr.selectedQuantities.isNotEmpty) {
        final List<WasteSummaryLine> result = [];
        wasteCtr.selectedQuantities.forEach((id, qty) {
          final item = wasteCtr.allItems.firstWhereOrNull((i) => i.id == id);
          if (item != null && qty > 0) {
            final surplus = id == 'pet_bening'
                ? 0.2
                : id == 'kardus_tebal'
                    ? 0.5
                    : 0.3;
            result.add(
              WasteSummaryLine(
                id: item.id,
                name: item.name,
                shortName: _shortLabel(item.name),
                category: item.category,
                estimatedKg: qty,
                actualKg: double.parse((qty + surplus).toStringAsFixed(1)),
                pricePerKg: item.pricePerUnit,
                points: (qty * 3.5).round().clamp(5, 30),
                icon: _iconForCategory(item.category),
                iconBgColor: _bgForCategory(item.category),
                iconColor: _colorForCategory(item.category),
              ),
            );
          }
        });
        if (result.isNotEmpty) return result;
      }
    }
    return _defaultLines;
  }

  String _shortLabel(String fullName) {
    if (fullName.contains('PET')) return 'Botol PET';
    if (fullName.contains('HDPE')) return 'Plastik HDPE';
    if (fullName.contains('Kardus')) return 'Kardus Box';
    if (fullName.contains('Kertas')) return 'Kertas HVS';
    if (fullName.contains('Aluminium')) return 'Aluminium';
    if (fullName.contains('Besi')) return 'Besi Campur';
    if (fullName.contains('Jelantah')) return 'Jelantah';
    return fullName.split(' ').take(2).join(' ');
  }

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Plastik':
        return Icons.local_drink_outlined;
      case 'Kertas & Kardus':
        return Icons.inventory_2_outlined;
      case 'Logam & Kaleng':
        return Icons.takeout_dining_outlined;
      case 'Minyak Jelantah':
        return Icons.water_drop_outlined;
      default:
        return Icons.recycling_rounded;
    }
  }

  Color _bgForCategory(String category) {
    switch (category) {
      case 'Plastik':
        return const Color(0xFFDFF7EC);
      case 'Kertas & Kardus':
        return const Color(0xFFFEF0D9);
      case 'Logam & Kaleng':
        return const Color(0xFFE0F2FE);
      case 'Minyak Jelantah':
        return const Color(0xFFFEF9C3);
      default:
        return const Color(0xFFE8F5E9);
    }
  }

  Color _colorForCategory(String category) {
    switch (category) {
      case 'Plastik':
        return const Color(0xFF006948);
      case 'Kertas & Kardus':
        return const Color(0xFFB45309);
      case 'Logam & Kaleng':
        return const Color(0xFF0369A1);
      case 'Minyak Jelantah':
        return const Color(0xFFA16207);
      default:
        return const Color(0xFF006948);
    }
  }

  // Pickup details from TiketPickupController if available
  String get pickupPointName {
    if (Get.isRegistered<TiketPickupController>()) {
      return Get.find<TiketPickupController>().selectedPoint.name.replaceAll('—', '-');
    }
    return 'Pickup Point Gebog 01 - Balai Desa Gondosari';
  }

  String get pickupPointShortName {
    if (Get.isRegistered<TiketPickupController>()) {
      return Get.find<TiketPickupController>().selectedPoint.shortName;
    }
    return 'Balai Desa Gondosari';
  }

  String get pickupAddress {
    if (Get.isRegistered<TiketPickupController>()) {
      return Get.find<TiketPickupController>().selectedPoint.address;
    }
    return 'Jl. Raya Rahtawu Gebog No. 14, RT 02 / RW 03, Kec. Gebog, Kudus';
  }

  String get pickupDateFull {
    if (Get.isRegistered<TiketPickupController>()) {
      final d = Get.find<TiketPickupController>().selectedDate;
      return '${d.dayName}, ${d.dateText} 2026';
    }
    return 'Kamis, 15 Oktober 2026';
  }

  String get pickupTimeRange {
    if (Get.isRegistered<TiketPickupController>()) {
      return Get.find<TiketPickupController>().selectedTime.timeRange;
    }
    return '08.00 - 10.00 WIB';
  }

  // Aggregated totals
  double get totalEstimatedKg =>
      wasteLines.fold(0.0, (sum, line) => sum + line.estimatedKg);

  double get totalActualKg =>
      wasteLines.fold(0.0, (sum, line) => sum + line.actualKg);

  double get totalSurplusKg =>
      double.parse((totalActualKg - totalEstimatedKg).toStringAsFixed(1));

  int get totalEstimatedSaldo =>
      wasteLines.fold(0, (sum, line) => sum + line.estimatedSubtotal);

  int get totalActualSubtotal =>
      wasteLines.fold(0, (sum, line) => sum + line.actualSubtotal);

  int get kudusHijauBonus => (totalActualSubtotal * 0.10).round();

  int get totalFinalPayout => totalActualSubtotal + kudusHijauBonus;

  int get totalEstimatedPoints =>
      wasteLines.fold(0, (sum, line) => sum + line.points);

  int get finalEcoPoints => 30;

  // Interactive actions
  void toggleTerms() => isTermsAgreed.value = !isTermsAgreed.value;

  void toggleSimulation() =>
      isSimulationExpanded.value = !isSimulationExpanded.value;

  void toggleWeighingAgreement() =>
      isWeighingAgreed.value = !isWeighingAgreed.value;

  void startSignatureStroke(Offset point) {
    signatureStrokes.add([point]);
  }

  void appendSignaturePoint(Offset point) {
    if (signatureStrokes.isEmpty) {
      signatureStrokes.add([point]);
    } else {
      signatureStrokes.last.add(point);
      signatureStrokes.refresh();
    }
  }

  void clearSignature() {
    signatureStrokes.clear();
  }

  void markCourierArrived() {
    isCourierArrived.value = true;
    etaMinutes.value = 0;
    remainingMeters.value = 0;
  }

  String formatRupiah(num amount) {
    final str = amount.round().toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final formatted = str.replaceAllMapped(reg, (Match m) => '${m[1]}.');
    return 'Rp $formatted';
  }
}
