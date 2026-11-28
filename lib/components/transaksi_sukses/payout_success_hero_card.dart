import 'package:flutter/material.dart';

class ReceiptTopBar extends StatelessWidget {
  final VoidCallback onClose;
  final VoidCallback onShare;
  final VoidCallback onDownloadPdf;

  const ReceiptTopBar({
    super.key,
    required this.onClose,
    required this.onShare,
    required this.onDownloadPdf,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          color: const Color(0xFFF1F5F9),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onClose,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Icon(Icons.close_rounded, size: 20, color: Color(0xFF131B2E)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'TRANSAKSI SUKSES',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF006948),
                  letterSpacing: 0.6,
                ),
              ),
              SizedBox(height: 1),
              Text(
                'Bukti Penimbangan Sah',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Material(
          color: const Color(0xFFF1F5F9),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onShare,
            child: const SizedBox(
              width: 38,
              height: 38,
              child: Icon(Icons.share_outlined, size: 18, color: Color(0xFF131B2E)),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Material(
          color: const Color(0xFFDFF7EC),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onDownloadPdf,
            child: const SizedBox(
              width: 38,
              height: 38,
              child: Icon(
                Icons.picture_as_pdf_outlined,
                size: 18,
                color: Color(0xFF006948),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PayoutSuccessHeroCard extends StatelessWidget {
  final String formattedTotalPayout;
  final int ecoPoints;

  const PayoutSuccessHeroCard({
    super.key,
    required this.formattedTotalPayout,
    required this.ecoPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFCFFAEA), Color(0xFFF0FDF8)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFA7F3D0)),
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF34D399),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF006948).withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 32,
                  color: Color(0xFF003824),
                ),
              ),
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.eco_rounded,
                    size: 13,
                    color: Color(0xFF006948),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFD1FAE5),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_rounded, size: 14, color: Color(0xFF006948)),
                SizedBox(width: 5),
                Flexible(
                  child: Text(
                    'Lunas & Terverifikasi IoT DLH',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF005136),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Saldo Berhasil Dicairkan!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: Color(0xFF131B2E),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Dana otomatis masuk ke Dompet Saldo RecycleSkill detik ini juga tanpa potongan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 12,
              color: Color(0xFF475569),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                const Text(
                  'TOTAL DITERIMA',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  formattedTotalPayout,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF006948),
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.stars_rounded,
                        size: 14,
                        color: Color(0xFFB45309),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '+$ecoPoints Poin Eco Aktif',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF92400E),
                        ),
                      ),
                    ],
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
