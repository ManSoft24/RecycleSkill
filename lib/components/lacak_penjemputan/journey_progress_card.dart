import 'package:flutter/material.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class JourneyProgressCard extends StatelessWidget {
  final bool isArrived;
  final VoidCallback onProceedToWeighing;

  const JourneyProgressCard({
    super.key,
    required this.isArrived,
    required this.onProceedToWeighing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Progres Perjalanan',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                'Live GPS Aktif',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF006948),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const _JourneyStep(
            title: 'Pesanan Dikonfirmasi',
            time: '08.00 WIB',
            desc: 'Jadwal diverifikasi oleh sistem Hub Gondosari.',
            isDone: true,
          ),
          const _JourneyStep(
            title: 'Berangkat dari Hub Balai Desa',
            time: '08.25 WIB',
            desc: 'Kurir membawa timbangan digital & karung daur ulang.',
            isDone: true,
          ),
          _JourneyStep(
            title: 'Sedang Menuju Rumahmu',
            time: isArrived ? '08.41 WIB' : 'Aktif',
            desc:
                "Posisi terkini: Melintasi Jl. Rahtawu km 1 (depan Masjid Jami' Rahtawu).",
            isDone: isArrived,
            isActive: !isArrived,
          ),
          _JourneyStep(
            title: 'Tiba & Penimbangan Digital',
            time: isArrived ? 'Aktif' : '±08.42 WIB',
            desc:
                'Poin saldo eco-wallet otomatis cair pasca penimbangan.',
            isDone: false,
            isActive: isArrived,
            isLast: true,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: onProceedToWeighing,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF006948),
                side: const BorderSide(color: Color(0xFF006948), width: 1.2),
                backgroundColor: const Color(0xFFF0FDF4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.scale_rounded, size: 18),
              label: const Text(
                'Kurir Tiba • Mulai Konfirmasi Timbangan',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyStep extends StatelessWidget {
  final String title;
  final String time;
  final String desc;
  final bool isDone;
  final bool isActive;
  final bool isLast;

  const _JourneyStep({
    required this.title,
    required this.time,
    required this.desc,
    this.isDone = false,
    this.isActive = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = isDone || isActive
        ? const Color(0xFF006948)
        : const Color(0xFFCBD5E1);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isDone || isActive ? color : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
                child: isDone
                    ? const Icon(Icons.check_rounded, size: 12, color: Colors.white)
                    : isActive
                        ? const Icon(Icons.circle, size: 7, color: Colors.white)
                        : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    color: isDone
                        ? const Color(0xFF006948)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: isDone || isActive
                                ? const Color(0xFF131B2E)
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        time,
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isActive
                              ? const Color(0xFF006948)
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    desc,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      color: Color(0xFF5A6577),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PickupWasteSummaryCard extends StatelessWidget {
  final List<WasteSummaryLine> wasteLines;
  final double totalEstimatedKg;
  final String formattedEstimatedSaldo;

  const PickupWasteSummaryCard({
    super.key,
    required this.wasteLines,
    required this.totalEstimatedKg,
    required this.formattedEstimatedSaldo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Sampah yang Dijemput',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEDFF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${wasteLines.length} Kategori',
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: wasteLines
                .map(
                  (line) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8FC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          line.shortName,
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${line.estimatedKg.toStringAsFixed(1)} kg',
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Estimasi Total Berat',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          color: Color(0xFF475569),
                        ),
                      ),
                      Text(
                        '${totalEstimatedKg.toStringAsFixed(1)} Kilogram',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Estimasi Eco-Wallet',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        color: Color(0xFF475569),
                      ),
                    ),
                    Text(
                      formattedEstimatedSaldo,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.bolt_rounded, size: 17, color: Color(0xFFB45309)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tips Penjemputan Cepat: Mohon siapkan sampah di depan teras rumah agar proses verifikasi dan penimbangan digital selesai dalam hitungan menit.',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      color: Color(0xFF78350F),
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
