import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/pages/kursus_page.dart';
import 'package:recycle_skill/routes.dart';

class DetailKursusPage extends StatefulWidget {
  const DetailKursusPage({super.key});

  @override
  State<DetailKursusPage> createState() => _DetailKursusPageState();
}

class _DetailKursusPageState extends State<DetailKursusPage> {
  final WalletController wallet = getOrPutWalletController();
  int _paymentIndex = 1; // 0: Saldo, 1: Poin Eco, 2: QRIS

  CourseCatalogItem get _course {
    final arg = Get.arguments;
    if (arg is CourseCatalogItem) return arg;
    return KursusPage.courses.first;
  }

  void _onEnroll() {
    final c = _course;
    if (_paymentIndex == 1 && wallet.ecoPoints.value < c.pricePoints) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text(
            'Poin Eco Belum Cukup',
            style: TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            'Dibutuhkan ${c.pricePoints} Poin Eco, sementara saldo poin Anda ${wallet.ecoPoints.value} Poin. Tukarkan sampah untuk menambah poin!',
            style: const TextStyle(fontFamily: 'Jakarta', fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Tutup'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Get.toNamed(Routes.tukar_sampah);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006948),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Tukar Sampah'),
            ),
          ],
        ),
      );
      return;
    }

    if (_paymentIndex == 0 && wallet.balance.value < c.priceRupiah) {
      Get.snackbar(
        'Saldo Tidak Cukup',
        'Saldo Anda belum mencukupi. Tukar sampah atau gunakan metode QRIS.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    if (_paymentIndex != 2) {
      wallet.enrollCourse(
        courseId: c.id,
        courseTitle: c.title,
        usePoints: _paymentIndex == 1,
        pointCost: c.pricePoints,
        rupiahCost: c.priceRupiah,
      );
    } else {
      wallet.enrolledCourseIds.add(c.id);
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.workspace_premium_rounded, color: Color(0xFF006948)),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Pendaftaran Berhasil!',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'Selamat! Anda terdaftar di "${c.title}". Akses ruang belajar, modul praktik, dan e-sertifikat DLH Kudus kini aktif.',
          style: const TextStyle(fontFamily: 'Jakarta', fontSize: 13, height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(() {});
              Get.toNamed(Routes.ruang_belajar, arguments: c);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF006948),
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text(
              'Akses Ruang Belajar',
              style: TextStyle(fontFamily: 'Jakarta', fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = _course;
    final isEnrolled = wallet.enrolledCourseIds.contains(c.id);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  Material(
                    color: const Color(0xFFF1F5F9),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Get.back(),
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
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Detail Kursus',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        Text(
                          '• Pendaftaran Terbuka',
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
                ],
              ),
            ),

            // Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Media Card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Image.asset(
                            c.imagePath,
                            width: double.infinity,
                            height: 210,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            left: 12,
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF006948),
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Text(
                                c.modeBadge,
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 12,
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.94),
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    size: 14,
                                    color: Color(0xFFD97706),
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    '${c.rating} (${c.reviewCount} ulasan)',
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF131B2E),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Title & Specs Card
                    Container(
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
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              _TagChip(c.category, const Color(0xFFDCFCE7), const Color(0xFF006948)),
                              _TagChip('Tingkat: Pemula s/d Mahir', const Color(0xFFEEF2FF), const Color(0xFF334155)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            c.title,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF131B2E),
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            c.overview,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 12.5,
                              color: Color(0xFF475569),
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _SpecBox('Durasi', c.duration, Icons.schedule_rounded),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SpecBox('Kapasitas', c.capacity, Icons.event_seat_outlined),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: _SpecBox('Waktu', c.schedule, Icons.calendar_today_rounded),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SpecBox('Sertifikasi', 'Resmi DLH Kudus', Icons.verified_outlined),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Instructor Card
                    Container(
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
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(28),
                                child: Image.asset(
                                  'image/instruktur_siti.png',
                                  width: 52,
                                  height: 52,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'INSTRUKTUR KURSUS • TERVERIFIKASI',
                                      style: TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF006948),
                                      ),
                                    ),
                                    Text(
                                      c.instructor,
                                      style: const TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF131B2E),
                                      ),
                                    ),
                                    Text(
                                      c.instructorBio,
                                      style: const TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Syllabus
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Modul Pembelajaran (4 Sesi Lengkap)',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          SizedBox(height: 12),
                          _SyllabusItem('1', 'Pilah & Olah Plastik Kresek', '45 Mnt'),
                          _SyllabusItem('2', 'Teknik Anyam & Pola Simpul', '60 Mnt'),
                          _SyllabusItem('3', 'Finishing & Handle Eco', '45 Mnt'),
                          _SyllabusItem('4', 'Quality Control & Penjualan', '30 Mnt'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Payment Method Selection
                    Obx(
                      () => Container(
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
                            const Text(
                              'Pilih Metode Pembayaran',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF131B2E),
                              ),
                            ),
                            const SizedBox(height: 10),
                            _PaymentTile(
                              title: 'Saldo Dompet Recycle',
                              subtitle:
                                  'Tersedia: ${wallet.formatRupiah(wallet.balance.value)}',
                              badge: 'Rekomendasi',
                              selected: _paymentIndex == 0,
                              onTap: () => setState(() => _paymentIndex = 0),
                            ),
                            const SizedBox(height: 8),
                            _PaymentTile(
                              title: 'Tukar ${c.pricePoints} Poin Eco',
                              subtitle:
                                  'Saldo Poin Kamu: ${wallet.ecoPoints.value} Poin',
                              badge: 'Bebas Rupiah',
                              selected: _paymentIndex == 1,
                              onTap: () => setState(() => _paymentIndex = 1),
                            ),
                            const SizedBox(height: 8),
                            _PaymentTile(
                              title: 'Transfer Bank / QRIS Instan',
                              subtitle: 'BCA, BRI, Mandiri, GoPay, OVO',
                              selected: _paymentIndex == 2,
                              onTap: () => setState(() => _paymentIndex = 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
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
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Pembayaran',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      Text(
                        _paymentIndex == 1
                            ? '${c.pricePoints} Poin Eco'
                            : wallet.formatRupiah(c.priceRupiah),
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF006948),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 46,
                  child: ElevatedButton(
                    onPressed: isEnrolled
                        ? () => Get.toNamed(Routes.ruang_belajar, arguments: c)
                        : _onEnroll,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      isEnrolled ? 'Buka Ruang Belajar' : 'Daftar Kelas Sekarang',
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const _TagChip(this.text, this.bg, this.fg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Jakarta',
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

class _SpecBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SpecBox(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8FC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: const Color(0xFF006948)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 10,
                    color: Color(0xFF64748B),
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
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

class _SyllabusItem extends StatelessWidget {
  final String number;
  final String title;
  final String duration;

  const _SyllabusItem(this.number, this.title, this.duration);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFFDCFCE7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF006948),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF131B2E),
              ),
            ),
          ),
          Text(
            duration,
            style: const TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? badge;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentTile({
    required this.title,
    required this.subtitle,
    this.badge,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF006948) : const Color(0xFFE2E8F0),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                      if (badge != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF85F8C4),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            badge!,
                            style: const TextStyle(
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
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected
                  ? const Color(0xFF006948)
                  : const Color(0xFFCBD5E1),
            ),
          ],
        ),
      ),
    );
  }
}
