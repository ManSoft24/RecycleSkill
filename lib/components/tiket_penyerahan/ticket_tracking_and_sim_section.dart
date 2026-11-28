import 'package:flutter/material.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class TicketTrackingAndSimSection extends StatelessWidget {
  final List<WasteSummaryLine> wasteLines;
  final double totalActualKg;
  final double totalSurplusKg;
  final String formattedActualTotal;
  final bool isSimulationExpanded;
  final VoidCallback onToggleSimulation;
  final String Function(num) formatRupiah;

  const TicketTrackingAndSimSection({
    super.key,
    required this.wasteLines,
    required this.totalActualKg,
    required this.totalSurplusKg,
    required this.formattedActualTotal,
    required this.isSimulationExpanded,
    required this.onToggleSimulation,
    required this.formatRupiah,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 5-Step Tracking Status Penukaran
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
                      'Tracking Status Penukaran',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAEDFF),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      '5 Tahap',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const _TicketTimelineStep(
                title: 'Pesanan Dibuat',
                badge: '14 Okt, 19.30',
                subtitle: 'Formulir penukaran sampah mandiri berhasil disubmit.',
                state: _StepState.done,
              ),
              const _TicketTimelineStep(
                title: 'Lokasi Terverifikasi',
                badge: '14 Okt, 19.31',
                subtitle: 'Pos Timbang Balai Desa Gondosari telah mengalokasikan slot.',
                state: _StepState.done,
              ),
              const _TicketTimelineStep(
                title: 'Menunggu Kedatangan',
                badge: 'Sedang Berjalan',
                subtitle: 'Harap hadir sesuai jadwal Kamis, 15 Okt 08.00 WIB untuk scan tiket.',
                state: _StepState.active,
              ),
              const _TicketTimelineStep(
                title: 'Penimbangan Digital Petugas',
                badge: 'Menunggu',
                subtitle: 'Petugas lapangan menimbang material secara presisi.',
                state: _StepState.pending,
              ),
              const _TicketTimelineStep(
                title: 'Verifikasi & Pencairan Saldo',
                badge: 'Tahap Akhir',
                subtitle: 'Saldo dompet RecyclePay bertambah otomatis detik itu juga.',
                state: _StepState.pending,
                isLast: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Interactive Simulation Preview: Hasil Penimbangan Petugas
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: onToggleSimulation,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDFF7EC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.scale_rounded,
                          color: Color(0xFF006948),
                          size: 19,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'Hasil Penimbangan Petugas',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF131B2E),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF85F8C4),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: const Text(
                                    'Simulasi Live',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF003824),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Pratinjau data aktual setelah verifikasi',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isSimulationExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: const Color(0xFF475569),
                      ),
                    ],
                  ),
                ),
              ),
              if (isSimulationExpanded) ...[
                const Divider(height: 1, color: Color(0xFFE2E8F0)),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Text(
                              'Status Timbangan Digital IoT',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11.5,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Terverifikasi Otomatis',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF006948),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...wasteLines.map(
                        (line) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            line.shortName,
                                            style: const TextStyle(
                                              fontFamily: 'Jakarta',
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF131B2E),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          '+${line.deltaKg.toStringAsFixed(1)} kg',
                                          style: const TextStyle(
                                            fontFamily: 'Jakarta',
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF006948),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'Berat Riil: ${line.actualKg.toStringAsFixed(1)} kg (${formatRupiah(line.pricePerKg)}/kg)',
                                      style: const TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 11,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                formatRupiah(line.actualSubtotal),
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF131B2E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 16, color: Color(0xFFE2E8F0)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'TOTAL RIIL DITIMBANG',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                Text(
                                  '${totalActualKg.toStringAsFixed(1)} kg (+${totalSurplusKg.toStringAsFixed(1)} kg bonus)',
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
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
                                'TOTAL SALDO MASUK',
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                formattedActualTotal,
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
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Operational Field Note
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFFDE68A)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.tips_and_updates_outlined,
                color: Color(0xFFB45309),
                size: 19,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Catatan Petugas Lapangan',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF92400E),
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Mohon pastikan botol plastik sudah dipadatkan dan tidak ada cairan tersisa agar nilai penimbangan maksimal dan tidak terkena potongan tara air.',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        color: Color(0xFF78350F),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _StepState { done, active, pending }

class _TicketTimelineStep extends StatelessWidget {
  final String title;
  final String badge;
  final String subtitle;
  final _StepState state;
  final bool isLast;

  const _TicketTimelineStep({
    required this.title,
    required this.badge,
    required this.subtitle,
    required this.state,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color dotColor = state == _StepState.done
        ? const Color(0xFF006948)
        : state == _StepState.active
            ? const Color(0xFF059669)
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
                  color: state == _StepState.pending ? Colors.white : dotColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: dotColor, width: 2),
                ),
                child: state == _StepState.done
                    ? const Icon(Icons.check_rounded, size: 12, color: Colors.white)
                    : state == _StepState.active
                        ? const Icon(Icons.circle, size: 7, color: Colors.white)
                        : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    color: state == _StepState.done
                        ? const Color(0xFF006948)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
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
                            color: state == _StepState.pending
                                ? const Color(0xFF64748B)
                                : const Color(0xFF131B2E),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        badge,
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: state == _StepState.active
                              ? const Color(0xFF006948)
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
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
