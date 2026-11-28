import 'package:flutter/material.dart';

class RecycleSkillPassCard extends StatelessWidget {
  final String referenceNumber;
  final String method;
  final VoidCallback onZoomQr;

  const RecycleSkillPassCard({
    super.key,
    required this.referenceNumber,
    this.method = 'Doorstep Kurir',
    required this.onZoomQr,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFF006948),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.recycling_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RECYCLESKILL PASS',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF006948),
                        letterSpacing: 0.4,
                      ),
                    ),
                    Text(
                      'Tiket Resmi Penukaran',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 7, color: Color(0xFF006948)),
                    SizedBox(width: 5),
                    Text(
                      'Menunggu Pickup',
                      style: TextStyle(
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
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'NOMOR REFERENSI',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      referenceNumber,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                    'Metode',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    method,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF006948),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: onZoomQr,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: const SizedBox(
                      width: 176,
                      height: 176,
                      child: CustomPaint(
                        painter: _RecycleQrPainter(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Tunjukkan QR Code ini kepada petugas lapangan untuk dipindai sebelum penimbangan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    color: Color(0xFF475569),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: Color(0xFF475569),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Pembaruan: 04:31',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Material(
                      color: const Color(0xFFDFF7EC),
                      borderRadius: BorderRadius.circular(8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: onZoomQr,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.zoom_in_rounded,
                                size: 15,
                                color: Color(0xFF006948),
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Perbesar QR',
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF006948),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RecycleQrDialog extends StatelessWidget {
  final String referenceNumber;

  const RecycleQrDialog({super.key, required this.referenceNumber});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'QR Code Penyerahan',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              referenceNumber,
              style: const TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF006948),
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(
              width: 230,
              height: 230,
              child: CustomPaint(painter: _RecycleQrPainter()),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006948),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Tutup',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecycleQrPainter extends CustomPainter {
  const _RecycleQrPainter();

  static const List<String> _matrix = [
    '111111101011001111111',
    '100000100100101000001',
    '101110101110001011101',
    '101110100011001011101',
    '101110101001101011101',
    '100000100110001000001',
    '111111101010101111111',
    '000000001101000000000',
    '101101110010110101101',
    '010010001100001010010',
    '110101100000001101101',
    '001010000000000010010',
    '101101100000001011011',
    '000000001011001000100',
    '111111100100101011010',
    '100000101011000100101',
    '101110100110111011010',
    '101110101001000100111',
    '101110100110101110001',
    '100000101000110001010',
    '111111100111001101101',
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final int n = _matrix.length;
    final double cell = size.width / n;
    final Paint darkPaint = Paint()..color = const Color(0xFF0A3D2C);
    final Paint accentPaint = Paint()..color = const Color(0xFF006948);

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        if (_matrix[r][c] == '1') {
          final isFinder = (r < 7 && c < 7) || (r < 7 && c >= n - 7) || (r >= n - 7 && c < 7);
          final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(c * cell + 0.4, r * cell + 0.4, cell - 0.8, cell - 0.8),
            Radius.circular(isFinder ? 1.5 : 1.0),
          );
          canvas.drawRRect(rect, isFinder ? accentPaint : darkPaint);
        }
      }
    }

    // Center RecycleSkill emblem dot
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.width * 0.11, Paint()..color = Colors.white);
    canvas.drawCircle(center, size.width * 0.08, accentPaint);
    final iconPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(center, size.width * 0.038, iconPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
