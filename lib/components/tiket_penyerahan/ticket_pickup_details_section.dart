import 'package:flutter/material.dart';

class TicketPickupDetailsSection extends StatelessWidget {
  final String dateText;
  final String timeRange;
  final String pickupPointShort;
  final String pickupAddress;
  final double totalEstimatedKg;
  final int itemCount;
  final String formattedEstimatedSaldo;

  const TicketPickupDetailsSection({
    super.key,
    required this.dateText,
    required this.timeRange,
    required this.pickupPointShort,
    required this.pickupAddress,
    required this.totalEstimatedKg,
    required this.itemCount,
    required this.formattedEstimatedSaldo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Jadwal Penjemputan
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFDFF7EC),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.calendar_month_rounded,
                  color: Color(0xFF006948),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'JADWAL PENJEMPUTAN',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dateText,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                    Text(
                      'Rentang: $timeRange',
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        color: Color(0xFF006948),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Titik Penjemputan (Alamat Warga)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEDFF),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.home_outlined,
                  color: Color(0xFF1E3A8A),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TITIK PENJEMPUTAN',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Rumah Bpk. Tio Wicaksono',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Jl. Rahtawu RT 03 / RW 02 Gondosari, Kec. Gebog, Kab. Kudus, Jawa Tengah 59333',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        color: Color(0xFF475569),
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      '"Sampah diletakkan di teras samping rumah, sudah terpisah per karung."',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Summary Metric Glance
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Estimasi Beban',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          totalEstimatedKg.toStringAsFixed(1),
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'kg',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$itemCount Jenis Material',
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Estimasi Masuk',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formattedEstimatedSaldo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF006948),
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Langsung ke Saldo',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Detail Lokasi & Jadwal Operasional
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TITIK PENYERAHAN',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Pickup Point Gebog 01 ($pickupPointShort)',
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                pickupAddress,
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12,
                  color: Color(0xFF475569),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(height: 1, color: Color(0xFFE2E8F0)),
              ),
              const Text(
                'JADWAL SESI',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$dateText • Pukul $timeRange (Sesi Pagi)',
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF131B2E),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
