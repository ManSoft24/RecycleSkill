import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/routes.dart';

class _MapSpot {
  final String id;
  final String pinLabel;
  final String title;
  final String region;
  final String address;
  final String schedule;
  final String status;
  final String filterTag;
  final double relX;
  final double relY;

  const _MapSpot({
    required this.id,
    required this.pinLabel,
    required this.title,
    required this.region,
    required this.address,
    required this.schedule,
    required this.status,
    required this.filterTag,
    required this.relX,
    required this.relY,
  });
}

class PetaPenjemputanPage extends StatefulWidget {
  final bool isEmbedded;

  const PetaPenjemputanPage({super.key, this.isEmbedded = true});

  @override
  State<PetaPenjemputanPage> createState() => _PetaPenjemputanPageState();
}

class _PetaPenjemputanPageState extends State<PetaPenjemputanPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Semua Titik';
  String _searchQuery = '';
  String _selectedSpotId = 'kudus';
  final Set<String> _favorites = {'kudus'};

  static const List<String> _filters = [
    'Semua Titik',
    'Gebog',
    'Jepang Pakis',
    'Kudus',
    'Besito',
  ];

  static const List<_MapSpot> _spots = [
    _MapSpot(
      id: 'gebog',
      pinLabel: 'Gobog',
      title: 'Pickup Point Gebog 01',
      region: 'Balai Desa Gondosari, Gebog',
      address: 'Jl. Raya Rahtawu Gebog No. 14, RT 02 / RW 03, Gondosari, Kudus',
      schedule: 'Kamis & Sabtu • 08.00 - 12.00 WIB',
      status: 'Buka',
      filterTag: 'Gebog',
      relX: 0.45,
      relY: 0.36,
    ),
    _MapSpot(
      id: 'kudus',
      pinLabel: 'Kudus',
      title: 'Kantor RecycleSkill',
      region: 'Kabupaten Kudus',
      address: 'Jl. Jenderal Sudirman No. 48, Pusat Kota Kudus, Jawa Tengah',
      schedule: 'Senin - Sabtu • 08.00 - 16.00 WIB',
      status: 'Buka',
      filterTag: 'Kudus',
      relX: 0.55,
      relY: 0.55,
    ),
    _MapSpot(
      id: 'jepang_pakis',
      pinLabel: 'Jepang Pakis',
      title: 'Pos Bank Sampah Jepang Pakis',
      region: 'Jati, Kabupaten Kudus',
      address: 'Jl. Raya Jepang Pakis No. 9, Kec. Jati, Kudus',
      schedule: 'Selasa & Jumat • 08.30 - 12.00 WIB',
      status: 'Buka',
      filterTag: 'Jepang Pakis',
      relX: 0.76,
      relY: 0.54,
    ),
    _MapSpot(
      id: 'besito',
      pinLabel: 'Betito',
      title: 'Pickup Point Lapangan Besito',
      region: 'Desa Besito, Gebog',
      address: 'Kompleks Olahraga Desa Besito, Kec. Gebog, Kudus',
      schedule: 'Jumat & Minggu • 08.00 - 11.00 WIB',
      status: 'Buka',
      filterTag: 'Besito',
      relX: 0.64,
      relY: 0.60,
    ),
    _MapSpot(
      id: 'kidangan',
      pinLabel: 'Kidangan',
      title: 'Drop Point Kidangan Hijau',
      region: 'Kidangan, Kudus',
      address: 'Jl. Lingkar Kidangan RT 04 / RW 01, Kudus',
      schedule: 'Senin & Kamis • 09.00 - 13.00 WIB',
      status: 'Buka',
      filterTag: 'Kudus',
      relX: 0.68,
      relY: 0.65,
    ),
  ];

  List<_MapSpot> get _visibleSpots {
    return _spots.where((spot) {
      final matchesFilter = _selectedFilter == 'Semua Titik' ||
          spot.filterTag.toLowerCase() == _selectedFilter.toLowerCase();
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          spot.title.toLowerCase().contains(q) ||
          spot.pinLabel.toLowerCase().contains(q) ||
          spot.region.toLowerCase().contains(q);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  _MapSpot get _activeSpot {
    final visible = _visibleSpots;
    if (visible.isEmpty) return _spots[1];
    return visible.firstWhere(
      (s) => s.id == _selectedSpotId,
      orElse: () => visible.first,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openSpotProfileSheet(_MapSpot spot) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'image/kantor_recycleskill.png',
                      width: 68,
                      height: 68,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${spot.status} • Resmi DLH Kudus',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF006948),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          spot.title,
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        Text(
                          spot.region,
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                spot.address,
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12.5,
                  color: Color(0xFF334155),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.schedule_rounded,
                    size: 16,
                    color: Color(0xFF006948),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      spot.schedule,
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF006948),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          Get.toNamed(Routes.tukar_sampah);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF006948),
                          side: const BorderSide(color: Color(0xFF006948)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Pilih Sampah',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          Get.toNamed(Routes.tiket_pickup);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006948),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Jadwalkan Pickup',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeSpot = _activeSpot;
    final visibleSpots = _visibleSpots;
    final isFav = _favorites.contains(activeSpot.id);

    return Scaffold(
      backgroundColor: const Color(0xFFD5F7E3),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Map Background
              Image.asset(
                'image/peta_kudus_bg.png',
                fit: BoxFit.cover,
              ),

              // Interactive Map Markers
              ...visibleSpots.map((spot) {
                final isSelected = spot.id == activeSpot.id;
                return Positioned(
                  left: (w * spot.relX - 42).clamp(12.0, w - 110),
                  top: (h * spot.relY - 26).clamp(150.0, h - 250),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedSpotId = spot.id),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF1C3125)
                                : Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.14),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Text(
                            spot.pinLabel,
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF1C3125),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: isSelected ? 16 : 12,
                          height: isSelected ? 16 : 12,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF006948)
                                : const Color(0xFF335547),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),

              // Top Header, Search & Filter Chips
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            if (!widget.isEmbedded)
                              IconButton(
                                onPressed: () => Get.back(),
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Color(0xFF1C3125),
                                ),
                              )
                            else
                              const SizedBox(width: 40),
                            const Expanded(
                              child: Text(
                                'Peta Penjemputan',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1C3125),
                                ),
                              ),
                            ),
                            const SizedBox(width: 40),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 14),
                              const Icon(
                                Icons.search_rounded,
                                color: Color(0xFF5A6B62),
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (v) =>
                                      setState(() => _searchQuery = v),
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 13.5,
                                    color: Color(0xFF131B2E),
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'Cari Titik atau Lokasi...',
                                    hintStyle: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 13.5,
                                      color: Color(0xFF64748B),
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                              Container(
                                height: 22,
                                width: 1,
                                color: const Color(0xFFE2E8F0),
                              ),
                              IconButton(
                                onPressed: () =>
                                    Get.toNamed(Routes.tiket_pickup),
                                icon: const Icon(
                                  Icons.tune_rounded,
                                  color: Color(0xFF1C3125),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 36,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _filters.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 8),
                            itemBuilder: (_, index) {
                              final f = _filters[index];
                              final active = _selectedFilter == f;
                              return GestureDetector(
                                onTap: () =>
                                    setState(() => _selectedFilter = f),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? const Color(0xFF2E5A47)
                                        : Colors.white.withValues(alpha: 0.92),
                                    borderRadius: BorderRadius.circular(9999),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.06),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    f,
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? Colors.white
                                          : const Color(0xFF2E5A47),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Recenter Map Button
              Positioned(
                right: 16,
                bottom: widget.isEmbedded ? 236 : 156,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  elevation: 4,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      setState(() {
                        _selectedFilter = 'Semua Titik';
                        _selectedSpotId = 'kudus';
                        _searchController.clear();
                        _searchQuery = '';
                      });
                    },
                    child: const SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        Icons.my_location_rounded,
                        color: Color(0xFF1C3125),
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom Location Preview Card (sits cleanly above floating bottom navbar)
              Positioned(
                left: 16,
                right: 16,
                bottom: widget.isEmbedded ? 108 : 20,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          'image/kantor_recycleskill.png',
                          width: 82,
                          height: 82,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    activeSpot.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF1C3125),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isFav) {
                                        _favorites.remove(activeSpot.id);
                                      } else {
                                        _favorites.add(activeSpot.id);
                                      }
                                    });
                                  },
                                  child: Icon(
                                    isFav
                                        ? Icons.star_rounded
                                        : Icons.star_outline_rounded,
                                    color: const Color(0xFF2E5A47),
                                    size: 22,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: Color(0xFF64748B),
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    activeSpot.region,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  activeSpot.status,
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF006948),
                                  ),
                                ),
                                SizedBox(
                                  height: 36,
                                  child: ElevatedButton(
                                    onPressed: () =>
                                        _openSpotProfileSheet(activeSpot),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF334E42),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Lihat Profil',
                                      style: TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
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
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
