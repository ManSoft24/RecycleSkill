import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class CourseCatalogItem {
  final String id;
  final String title;
  final String category;
  final String instructor;
  final String instructorBio;
  final String location;
  final String duration;
  final String capacity;
  final String schedule;
  final String modeBadge;
  final double rating;
  final int reviewCount;
  final String perkText;
  final int priceRupiah;
  final int pricePoints;
  final String imagePath;
  final String overview;

  const CourseCatalogItem({
    required this.id,
    required this.title,
    required this.category,
    required this.instructor,
    required this.instructorBio,
    required this.location,
    required this.duration,
    required this.capacity,
    required this.schedule,
    required this.modeBadge,
    required this.rating,
    required this.reviewCount,
    required this.perkText,
    required this.priceRupiah,
    required this.pricePoints,
    required this.imagePath,
    required this.overview,
  });
}

class KursusPage extends StatefulWidget {
  const KursusPage({super.key});

  static const List<CourseCatalogItem> courses = [
    CourseCatalogItem(
      id: 'kriya_plastik',
      title: 'Masterclass Kriya & Anyaman Serat Plastik Daur Ulang',
      category: 'Kerajinan Plastik',
      instructor: 'Bu Siti Rahayu',
      instructorBio:
          'Ketua Komunitas Daur Ulang Gondosari & Pengrajin Kriya Berpengalaman 8+ Tahun',
      location: 'Balai Desa Gondosari, Gebog',
      duration: '3 Jam Praktek',
      capacity: 'Sisa 6 Kursi (20)',
      schedule: 'Sabtu, 24 Okt 2026',
      modeBadge: 'Offline Workshop',
      rating: 4.9,
      reviewCount: 88,
      perkText: 'Gratis starter kit bahan anyam & pita daur ulang',
      priceRupiah: 45000,
      pricePoints: 350,
      imagePath: 'image/kursus_kriya.png',
      overview:
          'Kembangkan keahlian ekonomi sirkular warga Kudus menjadi produk bernilai jual tinggi. Ubah limbah kantong kresek rumah tangga menjadi anyaman tas estetis khas lokal Gebog.',
    ),
    CourseCatalogItem(
      id: 'kompos_bsf',
      title: 'Teknik Pembuatan Kompos Organik & Maggot BSF Rumahan',
      category: 'Kompos Organik',
      instructor: 'Kelompok Tani Lestari Gebog',
      instructorBio:
          'Praktisi Pertanian Organik & Pengolahan Limbah Dapur Berbasis Komunitas Kudus',
      location: 'Online & Field Visit Gebog',
      duration: '4 Modul Interaktif',
      capacity: 'Sisa 12 Kursi (25)',
      schedule: 'Minggu, 02 Nov 2026',
      modeBadge: 'Hybrid Kelas',
      rating: 4.8,
      reviewCount: 64,
      perkText: 'Termasuk starter mikroorganisme & e-sertifikat',
      priceRupiah: 35000,
      pricePoints: 280,
      imagePath: 'image/kursus_kompos.png',
      overview:
          'Pelajari cara mengolah sisa dapur rumah tangga menjadi kompos organik subur dan budidaya maggot BSF untuk pakan ternak bernilai ekonomis tinggi.',
    ),
  ];

  @override
  State<KursusPage> createState() => _KursusPageState();
}

class _KursusPageState extends State<KursusPage> {
  final WalletController wallet = getOrPutWalletController();
  final TextEditingController _searchCtr = TextEditingController();
  String _selectedCategory = 'Semua Kelas';
  String _searchQuery = '';

  static const List<String> _categories = [
    'Semua Kelas',
    'Kerajinan Plastik',
    'Kompos Organik',
    'Tekstil & Perca',
    'Bisnis Sirkular',
  ];

  List<CourseCatalogItem> get _filteredCourses {
    return KursusPage.courses.where((c) {
      final matchesCat =
          _selectedCategory == 'Semua Kelas' || c.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          c.title.toLowerCase().contains(q) ||
          c.instructor.toLowerCase().contains(q) ||
          c.category.toLowerCase().contains(q);
      return matchesCat && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchCtr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleCourses = _filteredCourses;

    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: const Color(0xFFFAF8FF),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF64748B),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchCtr,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13,
                        color: Color(0xFF131B2E),
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Cari workshop, kerajinan limbah, kompos...',
                        hintStyle: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 13,
                          color: Color(0xFF64748B),
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(
                      Icons.tune_rounded,
                      color: Color(0xFF334155),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Category Chips
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, idx) {
                  final cat = _categories[idx];
                  final active = _selectedCategory == cat;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: active ? const Color(0xFF006948) : Colors.white,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(
                          color: active
                              ? const Color(0xFF006948)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              active ? Colors.white : const Color(0xFF334155),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Hero Banner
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _HeroPill('Inisiatif Hijau Gebog'),
                      _HeroPill('840+ Warga Terlatih'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Kembangkan Skill Sirkular Warga Kudus',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Dapatkan sertifikat resmi, jejaring pengrajin, dan paket bahan daur ulang gratis langsung dari instruktur lokal berpengalaman.',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.88),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'BK • SR • AF • +28 Peserta',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF85F8C4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Get.toNamed(
                          Routes.detail_kursus,
                          arguments: KursusPage.courses.first,
                        ),
                        child: const Text(
                          'Daftar Sekarang ->',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Kursus Populer di Gebog
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kursus Populer di Gebog',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                      Text(
                        'Belajar tatap muka & praktek terpandu',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12,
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
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${visibleCourses.length} Kelas Aktif',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF006948),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            ...visibleCourses.map(
              (course) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CourseCard(
                  course: course,
                  isEnrolled: wallet.enrolledCourseIds.contains(course.id),
                  formatRupiah: wallet.formatRupiah,
                  onTap: () => Get.toNamed(
                    Routes.detail_kursus,
                    arguments: course,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 6),

            // Jadwal Tatap Muka Terdekat
            const Text(
              'Jadwal Tatap Muka Terdekat',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Praktek langsung di sentra kreasi Gebog',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 10),
            _WorkshopScheduleRow(
              month: 'OKT',
              day: '24',
              title: 'Anyam Tas Belanja Kresek',
              instructor: 'Bu Siti Rahayu',
              seats: 'Sisa 6 Kursi',
              onTap: () => Get.toNamed(
                Routes.detail_kursus,
                arguments: KursusPage.courses[0],
              ),
            ),
            const SizedBox(height: 10),
            _WorkshopScheduleRow(
              month: 'NOV',
              day: '02',
              title: 'Biokonversi Sampah & Maggot',
              instructor: 'Kang Ahmad Fauzi',
              seats: 'Sisa 12 Kursi',
              onTap: () => Get.toNamed(
                Routes.detail_kursus,
                arguments: KursusPage.courses[1],
              ),
            ),
            const SizedBox(height: 20),

            // Video Modul Kilat
            const Text(
              'Video Modul Kilat',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Tonton kapan saja, tukar saldo sampah',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 10),
            _VideoModuleTile(
              imagePath: 'image/modul_pot_pet.png',
              duration: '14 Menit • Tingkat Pemula',
              title: 'Pot Mandiri Botol PET',
              priceLabel: 'Gratis Belajar',
              ctaLabel: 'Putar',
              onTap: () {
                Get.snackbar(
                  'Video Modul',
                  'Memutar modul gratis: Pot Mandiri Botol PET (14 Menit)',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: const Color(0xFF006948),
                  colorText: Colors.white,
                  margin: const EdgeInsets.all(16),
                  borderRadius: 12,
                );
              },
            ),
            const SizedBox(height: 10),
            _VideoModuleTile(
              imagePath: 'image/modul_zero_waste.png',
              duration: '18 Menit • Modul Premium',
              title: 'Zero-Waste Kitchen',
              priceLabel: 'Rp 10.000 / 80 Poin',
              ctaLabel: 'Buka',
              onTap: () => Get.toNamed(
                Routes.detail_kursus,
                arguments: KursusPage.courses[1],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  final String text;
  const _HeroPill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Jakarta',
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final CourseCatalogItem course;
  final bool isEnrolled;
  final String Function(num) formatRupiah;
  final VoidCallback onTap;

  const _CourseCard({
    required this.course,
    required this.isEnrolled,
    required this.formatRupiah,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  course.imagePath,
                  width: double.infinity,
                  height: 170,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      course.location,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF006948),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      course.duration,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isEnrolled ? 'Sudah Terdaftar' : course.modeBadge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF006948),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 15,
                            color: Color(0xFFD97706),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${course.rating} (${course.reviewCount} ulasan)',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    course.title,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF131B2E),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    course.instructor,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    course.perkText,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF006948),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatRupiah(course.priceRupiah),
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF131B2E),
                              ),
                            ),
                            Text(
                              'atau ${course.pricePoints} Poin Eco',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11,
                                color: Color(0xFF006948),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: onTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006948),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          isEnrolled ? 'Lihat Kelas' : 'Ikuti Kelas',
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontWeight: FontWeight.w700,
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
      ),
    );
  }
}

class _WorkshopScheduleRow extends StatelessWidget {
  final String month;
  final String day;
  final String title;
  final String instructor;
  final String seats;
  final VoidCallback onTap;

  const _WorkshopScheduleRow({
    required this.month,
    required this.day,
    required this.title,
    required this.instructor,
    required this.seats,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  month,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF006948),
                  ),
                ),
                Text(
                  day,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF003824),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$instructor • $seats',
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onTap,
            child: const Text(
              'Daftar Kursi',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF006948),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoModuleTile extends StatelessWidget {
  final String imagePath;
  final String duration;
  final String title;
  final String priceLabel;
  final String ctaLabel;
  final VoidCallback onTap;

  const _VideoModuleTile({
    required this.imagePath,
    required this.duration,
    required this.title,
    required this.priceLabel,
    required this.ctaLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 68,
              height: 68,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  duration,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 10.5,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  priceLabel,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF006948),
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDCFCE7),
              foregroundColor: const Color(0xFF005136),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              ctaLabel,
              style: const TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
