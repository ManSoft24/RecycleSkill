import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/pages/kursus_page.dart';

class _LearningModule {
  final int index;
  final String title;
  final String duration;
  final String summary;

  const _LearningModule({
    required this.index,
    required this.title,
    required this.duration,
    required this.summary,
  });
}

class RuangBelajarPage extends StatelessWidget {
  const RuangBelajarPage({super.key});

  static const List<_LearningModule> _modules = [
    _LearningModule(
      index: 0,
      title: '1. Pilah & Olah Plastik Kresek',
      duration: '45 Menit',
      summary:
          'Teknik pemotongan spiral, pembersihan higienis, dan penguatan serat tali plastik.',
    ),
    _LearningModule(
      index: 1,
      title: '2. Teknik Anyam & Pola Simpul',
      duration: '60 Menit',
      summary:
          'Praktik langsung membuat rangka keranjang, pola anyam sasak ganda, dan kuncian sudut.',
    ),
    _LearningModule(
      index: 2,
      title: '3. Finishing & Handle Eco',
      duration: '45 Menit',
      summary:
          'Pemasangan handle kulit sintetis daur ulang, perapihan ujung anyaman, dan finishing anti-air.',
    ),
    _LearningModule(
      index: 3,
      title: '4. Quality Control & Penjualan',
      duration: '30 Menit',
      summary:
          'Penetapan harga produk kriya, kurasi standar pasar, dan cara listing di Pasar RecycleSkill.',
    ),
  ];

  CourseCatalogItem get _course {
    final arg = Get.arguments;
    if (arg is CourseCatalogItem) return arg;
    return KursusPage.courses.first;
  }

  @override
  Widget build(BuildContext context) {
    final wallet = getOrPutWalletController();
    final course = _course;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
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
                          'Ruang Belajar & Sertifikat',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        Text(
                          '• Akses Materi & E-Sertifikat Resmi DLH',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                child: Obx(() {
                  final done = wallet.getCompletedModules(course.id);
                  final progress = done.length / _modules.length;
                  final allDone = done.length == _modules.length;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Course Progress Banner
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF007A55), Color(0xFF004F35)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.title,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Instruktur: ${course.instructor}',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Progres Belajar (${done.length}/${_modules.length} Modul)',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${(progress * 100).round()}%',
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF85F8C4),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(9999),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 8,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.2),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFF85F8C4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      const Text(
                        'Daftar Modul Praktik',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Centang setiap modul setelah selesai dipelajari untuk menerbitkan E-Sertifikat.',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 12),

                      ..._modules.map((m) {
                        final isDone = done.contains(m.index);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () =>
                                wallet.toggleCourseModule(course.id, m.index),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: isDone
                                    ? const Color(0xFFF0FDF4)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isDone
                                      ? const Color(0xFF006948)
                                      : const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    isDone
                                        ? Icons.check_circle_rounded
                                        : Icons.play_circle_outline_rounded,
                                    color: isDone
                                        ? const Color(0xFF006948)
                                        : const Color(0xFF64748B),
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                m.title,
                                                style: const TextStyle(
                                                  fontFamily: 'Jakarta',
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xFF131B2E),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              m.duration,
                                              style: const TextStyle(
                                                fontFamily: 'Jakarta',
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: Color(0xFF006948),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          m.summary,
                                          style: const TextStyle(
                                            fontFamily: 'Jakarta',
                                            fontSize: 12,
                                            color: Color(0xFF475569),
                                            height: 1.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 14),

                      // Official E-Certificate Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: allDone
                              ? const Color(0xFFECFDF5)
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: allDone
                                ? const Color(0xFF006948)
                                : const Color(0xFFCBD5E1),
                            width: allDone ? 1.6 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              allDone
                                  ? Icons.workspace_premium_rounded
                                  : Icons.lock_outline_rounded,
                              size: 40,
                              color: allDone
                                  ? const Color(0xFF006948)
                                  : const Color(0xFF94A3B8),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              allDone
                                  ? 'E-SERTIFIKAT RESMI DLH KUDUS'
                                  : 'E-Sertifikat Belum Terbuka',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: allDone
                                    ? const Color(0xFF004F35)
                                    : const Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              allDone
                                  ? 'Diberikan kepada Tio Wicaksono atas kelulusan kelas "${course.title}".\nNo. Seri: #CERT-DLH-KDS-2026-089'
                                  : 'Selesaikan seluruh ${_modules.length} modul di atas untuk membuka & mengunduh E-Sertifikat resmi DLH Kabupaten Kudus.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12,
                                color: Color(0xFF334155),
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 14),
                            if (allDone)
                              SizedBox(
                                width: double.infinity,
                                height: 44,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Get.snackbar(
                                      'E-Sertifikat Diunduh',
                                      'Sertifikat #CERT-DLH-KDS-2026-089.pdf tersimpan di perangkat.',
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: const Color(0xFF006948),
                                      colorText: Colors.white,
                                      margin: const EdgeInsets.all(16),
                                      borderRadius: 12,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF006948),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  icon: const Icon(Icons.download_rounded, size: 18),
                                  label: const Text(
                                    'Unduh E-Sertifikat PDF',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              )
                            else
                              SizedBox(
                                width: double.infinity,
                                height: 42,
                                child: OutlinedButton(
                                  onPressed: () {
                                    for (final m in _modules) {
                                      if (!done.contains(m.index)) {
                                        wallet.toggleCourseModule(
                                          course.id,
                                          m.index,
                                        );
                                      }
                                    }
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF006948),
                                    side: const BorderSide(
                                      color: Color(0xFF006948),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Selesaikan Semua Modul',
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
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
