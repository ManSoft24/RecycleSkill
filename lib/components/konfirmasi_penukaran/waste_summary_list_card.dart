import 'package:flutter/material.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class WasteSummaryListCard extends StatelessWidget {
  final List<WasteSummaryLine> items;
  final double totalEstimatedKg;
  final String formattedTotalSaldo;
  final int totalPoints;
  final String Function(num) formatRupiah;

  const WasteSummaryListCard({
    super.key,
    required this.items,
    required this.totalEstimatedKg,
    required this.formattedTotalSaldo,
    required this.totalPoints,
    required this.formatRupiah,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                color: Color(0xFF006948),
                size: 18,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Daftar Sampah Bernilai Ekonomi',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEDFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${items.length} Jenis',
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF3D4A42),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...List.generate(items.length, (index) {
            final line = items[index];
            return Padding(
              padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 10),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F8FC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: line.iconBgColor,
                        borderRadius: BorderRadius.circular(10),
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
                            '${line.estimatedKg.toStringAsFixed(1)} kg • @${formatRupiah(line.pricePerKg)}/kg',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF5A6577),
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
                          formatRupiah(line.estimatedSubtotal),
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '+${line.points} Pts',
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF006948),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: Color(0xFFE2E8F0)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Total Berat Estimasi',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${totalEstimatedKg.toStringAsFixed(1)} kg',
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF131B2E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ESTIMASI TOTAL SALDO',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5A6577),
                        letterSpacing: 0.3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Langsung masuk ke e-wallet',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formattedTotalSaldo,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF006948),
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9DF8CC),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.stars_rounded,
                          size: 13,
                          color: Color(0xFF003824),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '+$totalPoints Poin Recycle',
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF003824),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
