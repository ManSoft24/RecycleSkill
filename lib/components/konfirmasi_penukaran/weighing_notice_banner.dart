import 'package:flutter/material.dart';

class WeighingNoticeBanner extends StatelessWidget {
  const WeighingNoticeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
            Icons.info_outline_rounded,
            color: Color(0xFFB45309),
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catatan Penting Penimbangan:',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF92400E),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Estimasi nilai bersifat acuan awal. Nilai akhir saldo yang masuk akan dihitung otomatis oleh sistem berdasarkan hasil penimbangan akurat timbangan digital oleh petugas resmi di lokasi.',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    color: Color(0xFF78350F),
                    height: 1.45,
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

class HandoverSopCard extends StatelessWidget {
  const HandoverSopCard({super.key});

  static const List<String> _guidelines = [
    'Pastikan botol dipipihkan & bersih dari sisa cairan',
    'Kardus dilipat rapi & diikat tali/benang',
    'Tunjukkan tiket QR Code kepada petugas saat tiba di lokasi',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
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
          const Row(
            children: [
              Icon(
                Icons.checklist_rounded,
                color: Color(0xFF006948),
                size: 18,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Panduan Singkat Penyerahan',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(_guidelines.length, (i) {
            return Padding(
              padding: EdgeInsets.only(bottom: i == _guidelines.length - 1 ? 0 : 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.only(top: 1),
                    decoration: const BoxDecoration(
                      color: Color(0xFFDFF7EC),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF006948),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _guidelines[i],
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12.5,
                        color: Color(0xFF334155),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
