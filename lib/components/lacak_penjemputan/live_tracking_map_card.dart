import 'package:flutter/material.dart';

class LacakSubHeader extends StatelessWidget {
  final String transactionId;
  final bool isArrived;

  const LacakSubHeader({
    super.key,
    required this.transactionId,
    required this.isArrived,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Lacak Penjemputan',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'ID: $transactionId',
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
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFDCFCE7),
            borderRadius: BorderRadius.circular(9999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.circle, size: 7, color: Color(0xFF006948)),
              const SizedBox(width: 6),
              Text(
                isArrived ? 'Kurir di Lokasi' : 'Sedang Menuju Lokasi',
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
    );
  }
}

class LiveTrackingMapCard extends StatelessWidget {
  final int etaMinutes;
  final int remainingMeters;
  final VoidCallback onShareLocation;
  final VoidCallback onRecenter;

  const LiveTrackingMapCard({
    super.key,
    required this.etaMinutes,
    required this.remainingMeters,
    required this.onShareLocation,
    required this.onRecenter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 292,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('image/map_gebog_bg.png', fit: BoxFit.cover),
          Image.asset('image/map_gebog_roads.png', fit: BoxFit.cover),
          const CustomPaint(painter: _TrackingRoutePainter()),

          // Area labels
          const Positioned(
            left: 16,
            top: 56,
            child: Text(
              'Desa Gondosari',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3D5A4C),
              ),
            ),
          ),
          const Positioned(
            right: 54,
            top: 52,
            child: Text(
              'Kec. Gebog',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3D5A4C),
              ),
            ),
          ),

          // Top-left Address Pill
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9999),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.location_on_rounded, size: 14, color: Color(0xFF006948)),
                  SizedBox(width: 4),
                  Text(
                    'Jl. Rahtawu RT 02',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Top-right Floating Map Action Buttons
          Positioned(
            right: 12,
            top: 12,
            child: Column(
              children: [
                _MapCircleBtn(
                  icon: Icons.share_outlined,
                  onTap: onShareLocation,
                ),
                const SizedBox(height: 8),
                _MapCircleBtn(
                  icon: Icons.my_location_rounded,
                  onTap: onRecenter,
                ),
              ],
            ),
          ),

          // Courier Pin (Budi Santoso)
          Positioned(
            left: 112,
            top: 104,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF006948),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Budi Santoso',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        etaMinutes > 0
                            ? '±$etaMinutes Menit Menuju Lokasi'
                            : 'Tiba di Lokasi',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 8.5,
                          color: Color(0xFF85F8C4),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color(0xFF006948),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                  ),
                  child: const Icon(
                    Icons.electric_moped_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // User Destination Pin (Lokasimu Tio)
          Positioned(
            right: 54,
            top: 78,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Column(
                    children: [
                      Text(
                        'Lokasimu (Tio)',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                      Text(
                        'RT 03 / RW 02 Gondosari',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 8,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDC2626),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                  ),
                  child: const Icon(Icons.home_rounded, size: 12, color: Colors.white),
                ),
              ],
            ),
          ),

          // Bottom Floating ETA Card
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.near_me_rounded,
                      color: Color(0xFF006948),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              etaMinutes > 0 ? '±$etaMinutes Menit' : 'Sudah Tiba',
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF006948),
                              ),
                            ),
                            const Text(
                              '(08.42 WIB)',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          remainingMeters > 0
                              ? 'Tersisa $remainingMeters meter lagi'
                              : 'Kurir berada di depan lokasi penjemputan',
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Tepat Waktu',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0369A1),
                      ),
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

class _MapCircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MapCircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, size: 18, color: const Color(0xFF131B2E)),
        ),
      ),
    );
  }
}

class _TrackingRoutePainter extends CustomPainter {
  const _TrackingRoutePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.25, size.height * 0.72)
      ..quadraticBezierTo(
        size.width * 0.42,
        size.height * 0.56,
        size.width * 0.52,
        size.height * 0.48,
      )
      ..quadraticBezierTo(
        size.width * 0.65,
        size.height * 0.38,
        size.width * 0.77,
        size.height * 0.36,
      );

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;

    final routePaint = Paint()
      ..color = const Color(0xFF006948)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, borderPaint);
    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
