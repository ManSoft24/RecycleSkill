import 'package:flutter/material.dart';

class WeighingTopHeader extends StatelessWidget {
  final String transactionId;
  final VoidCallback onBack;
  final VoidCallback onHelp;

  const WeighingTopHeader({
    super.key,
    required this.transactionId,
    required this.onBack,
    required this.onHelp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Material(
              color: const Color(0xFFF1F5F9),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onBack,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.arrow_back_rounded,
                    size: 20,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Konfirmasi Timbangan',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    transactionId,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Material(
              color: const Color(0xFFF1F5F9),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onHelp,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.help_outline_rounded,
                    size: 20,
                    color: Color(0xFF131B2E),
                  ),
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
            color: const Color(0xFFDCFCE7),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFBBF7D0)),
          ),
          child: Row(
            children: [
              const Icon(Icons.circle, size: 8, color: Color(0xFF006948)),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Kurir di Lokasi • Sedang Menimbang',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF005136),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Tatap Muka',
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
        ),
      ],
    );
  }
}

class CourierScaleCard extends StatelessWidget {
  const CourierScaleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Image.asset(
                        'image/kurir_budi.png',
                        width: 54,
                        height: 54,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              const Text(
                                'Petugas Lapangan',
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDFF7EC),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'Mitra DLH',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF006948),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          const Row(
                            children: [
                              Text(
                                'Budi Santoso',
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF131B2E),
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.verified_rounded,
                                size: 15,
                                color: Color(0xFF006948),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              _MetaPill(label: 'KRG-042 (Gebog)', isAccent: true),
                              _MetaPill(label: 'Plat K 4819 BT', isAccent: false),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFF006948),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.bluetooth_connected_rounded,
                      size: 16,
                      color: Color(0xFF006948),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Scale #SCL-GBG-04 (Terhubung Real-time)',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ),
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
                        'Aktif',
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
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFE6FAF3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF99F6E4)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFF006948),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.hourglass_bottom_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Text(
                            'Tera Resmi DLH Kab. Kudus',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF064E3B),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF006948),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            '±5g',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Data bobot tertera dijamin akurat secara legal dan tersinkronisasi otomatis via sensor presisi nirkabel tanpa input manual.',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        color: Color(0xFF065F46),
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

class _MetaPill extends StatelessWidget {
  final String label;
  final bool isAccent;

  const _MetaPill({required this.label, required this.isAccent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: isAccent ? const Color(0xFFDFF7EC) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Jakarta',
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: isAccent ? const Color(0xFF005136) : const Color(0xFF475569),
        ),
      ),
    );
  }
}
