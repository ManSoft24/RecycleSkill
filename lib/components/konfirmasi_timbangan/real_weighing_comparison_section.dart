import 'package:flutter/material.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class RealWeighingComparisonSection extends StatelessWidget {
  final List<WasteSummaryLine> wasteLines;
  final double totalEstimatedKg;
  final double totalActualKg;
  final double totalSurplusKg;
  final int kudusHijauBonus;
  final int totalEstimatedSaldo;
  final int totalFinalPayout;
  final int ecoPoints;
  final String Function(num) formatRupiah;

  const RealWeighingComparisonSection({
    super.key,
    required this.wasteLines,
    required this.totalEstimatedKg,
    required this.totalActualKg,
    required this.totalSurplusKg,
    required this.kudusHijauBonus,
    required this.totalEstimatedSaldo,
    required this.totalFinalPayout,
    required this.ecoPoints,
    required this.formatRupiah,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hasil Timbang Riil',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Perbandingan estimasi awal vs timbangan kurir',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.trending_up_rounded,
                    size: 14,
                    color: Color(0xFF006948),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Surplus +${totalSurplusKg.toStringAsFixed(1)} kg',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF005136),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Item comparison cards
        ...wasteLines.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: line.iconBgColor,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Icon(line.icon, color: line.iconColor, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              line.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF131B2E),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${formatRupiah(line.pricePerKg)} / kg',
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            formatRupiah(line.actualSubtotal),
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF006948),
                            ),
                          ),
                          Text(
                            'Est. ${formatRupiah(line.estimatedSubtotal)}',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              color: Color(0xFF94A3B8),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8FC),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Est: ${line.estimatedKg.toStringAsFixed(1)} kg  →  Riil: ${line.actualKg.toStringAsFixed(1)} kg',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF85F8C4),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '+${line.deltaKg.toStringAsFixed(1)} kg',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF003824),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Akumulasi Total Bobot
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8FC),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Akumulasi Total Bobot',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                    Text(
                      'Hasil timbang di lokasi',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${totalActualKg.toStringAsFixed(1)} kg',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF006948),
                    ),
                  ),
                  Text(
                    '(surplus dari est. ${totalEstimatedKg.toStringAsFixed(1)} kg)',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Kudus Hijau Bonus Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFFDE68A)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Standar Kudus Hijau',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFB45309),
                          ),
                        ),
                        Text(
                          'Pemilahan Sangat Bersih',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF78350F),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '+10% Bonus',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFDE68A)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Tambahan Tunai Daur Ulang',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '+${formatRupiah(kudusHijauBonus)}',
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Reward Eco Hero Kudus',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF78350F),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '+$ecoPoints Poin Eco',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFB45309),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Total Saldo Masuk Card (Emerald Gradient)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF006948), Color(0xFF004730)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'TOTAL SALDO MASUK',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white.withValues(alpha: 0.8),
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Instan ke Dompet',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF85F8C4),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    formatRupiah(totalFinalPayout),
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Est. ${formatRupiah(totalEstimatedSaldo)}',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.65),
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Colors.white.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Langsung cair seketika ke Dompet Saldo RecycleSkill setelah tanda tangan disetujui.',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 11.5,
                  color: Colors.white.withValues(alpha: 0.85),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
