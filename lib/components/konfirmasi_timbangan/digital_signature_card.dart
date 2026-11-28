import 'package:flutter/material.dart';

class DigitalSignatureCard extends StatelessWidget {
  final List<List<Offset>> strokes;
  final bool isAgreed;
  final ValueChanged<Offset> onPanStart;
  final ValueChanged<Offset> onPanUpdate;
  final VoidCallback onReset;
  final VoidCallback onToggleAgreed;

  const DigitalSignatureCard({
    super.key,
    required this.strokes,
    required this.isAgreed,
    required this.onPanStart,
    required this.onPanUpdate,
    required this.onReset,
    required this.onToggleAgreed,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tanda Tangan Warga',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                    Text(
                      'Konfirmasi persetujuan timbangan riil',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onReset,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 15,
                  color: Color(0xFF006948),
                ),
                label: const Text(
                  'Reset Tanda Tangan',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF006948),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Nama Penyetor: Tio Wicaksono',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF334155),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Digital Pad Ready',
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
                ),
                GestureDetector(
                  onPanStart: (d) => onPanStart(d.localPosition),
                  onPanUpdate: (d) => onPanUpdate(d.localPosition),
                  child: Container(
                    width: double.infinity,
                    height: 118,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Stack(
                      children: [
                        if (strokes.isEmpty)
                          const Center(
                            child: Text(
                              'Goreskan tanda tangan di sini',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        CustomPaint(
                          size: const Size(double.infinity, 118),
                          painter: _SignaturePainter(strokes),
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 8, 12, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Jl. Rahtawu RT 03/RW 02 Gondosari',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 10.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        '15 Okt 2026 • 10:42 WIB',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onToggleAgreed,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.only(top: 1),
                    decoration: BoxDecoration(
                      color: isAgreed ? const Color(0xFF006948) : Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: isAgreed
                            ? const Color(0xFF006948)
                            : const Color(0xFF94A3B8),
                        width: 1.5,
                      ),
                    ),
                    child: isAgreed
                        ? const Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Saya menyatakan bahwa hasil timbangan digital di hadapan kurir sudah sesuai, benar, dan sah untuk dicairkan.',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        color: Color(0xFF334155),
                        height: 1.4,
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

class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;

  _SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF131B2E)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}

class WeighingStickyBottomBar extends StatelessWidget {
  final bool isAgreed;
  final VoidCallback onApprovePayout;
  final VoidCallback onDispute;

  const WeighingStickyBottomBar({
    super.key,
    required this.isAgreed,
    required this.onApprovePayout,
    required this.onDispute,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: onApprovePayout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isAgreed
                        ? const Color(0xFF006948)
                        : const Color(0xFF94A3B8),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.done_all_rounded, size: 19),
                  label: const Text(
                    'Setujui & Cairkan Saldo Sekarang',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton.icon(
                  onPressed: onDispute,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF334155),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    backgroundColor: const Color(0xFFF8FAFC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded, size: 17),
                  label: const Text(
                    'Ajukan Timbang Ulang / Sanggah',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
