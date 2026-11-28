import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class _UmkmProduct {
  final String id;
  final String title;
  final String seller;
  final String category;
  final String badge;
  final int price;
  final String? wasteEquivalent;
  final double rating;
  final int reviews;
  final String imagePath;

  const _UmkmProduct({
    required this.id,
    required this.title,
    required this.seller,
    required this.category,
    required this.badge,
    required this.price,
    this.wasteEquivalent,
    required this.rating,
    required this.reviews,
    required this.imagePath,
  });
}

class TukarHadiahPages extends StatefulWidget {
  const TukarHadiahPages({super.key});

  @override
  State<TukarHadiahPages> createState() => _TukarHadiahPagesState();
}

class _TukarHadiahPagesState extends State<TukarHadiahPages> {
  final WalletController wallet = getOrPutWalletController();
  final TextEditingController _searchCtr = TextEditingController();
  String _selectedCategory = 'Semua Produk';
  String _searchQuery = '';

  final Map<String, int> _cart = {
    'kompos_super': 1,
    'eco_totebag': 1,
  };

  static const List<String> _categories = [
    'Semua Produk',
    'UMKM Gebog',
    'Ramah Lingkungan',
    'Daur Ulang Plastik',
    'Pupuk Organik',
    'Kerajinan Tangan',
  ];

  static const List<_UmkmProduct> _products = [
    _UmkmProduct(
      id: 'kompos_super',
      title: 'Pupuk Kompos Organik Super 2.5 kg',
      seller: 'Bank Sampah Mandiri',
      category: 'Pupuk Organik',
      badge: 'Eco-Friendly',
      price: 25000,
      wasteEquivalent: '≈ 5.5 kg kardus',
      rating: 4.9,
      reviews: 128,
      imagePath: 'image/produk_kompos.png',
    ),
    _UmkmProduct(
      id: 'eco_totebag',
      title: 'Eco Tote Bag Serat Plastik Daur Ulang',
      seller: 'Kriya Plastik Menawan',
      category: 'Daur Ulang Plastik',
      badge: 'Daur Ulang',
      price: 38000,
      wasteEquivalent: '≈ 8.4 kg botol PET',
      rating: 4.8,
      reviews: 84,
      imagePath: 'image/produk_totebag.png',
    ),
    _UmkmProduct(
      id: 'coaster_terrazzo',
      title: 'Coaster Set Terrazzo Tutup Botol PET (Isi 4)',
      seller: 'UMKM Gribig Lestari',
      category: 'UMKM Gebog',
      badge: 'Upcycled',
      price: 32000,
      rating: 4.9,
      reviews: 42,
      imagePath: 'image/produk_coaster.png',
    ),
    _UmkmProduct(
      id: 'wadah_bambu',
      title: 'Wadah Serbaguna Anyaman Bambu Gebog',
      seller: 'Pengrajin Besito',
      category: 'Kerajinan Tangan',
      badge: 'Karya Lokal',
      price: 40000,
      rating: 5.0,
      reviews: 96,
      imagePath: 'image/produk_bambu.png',
    ),
  ];

  List<_UmkmProduct> get _filteredProducts {
    return _products.where((p) {
      final matchesCat = _selectedCategory == 'Semua Produk' ||
          _selectedCategory == 'Ramah Lingkungan' ||
          p.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.seller.toLowerCase().contains(q);
      return matchesCat && matchesSearch;
    }).toList();
  }

  int get _cartCount => _cart.values.fold(0, (sum, q) => sum + q);

  int get _cartTotal {
    int total = 0;
    _cart.forEach((id, qty) {
      final p = _products.firstWhereOrNull((e) => e.id == id);
      if (p != null) total += p.price * qty;
    });
    return total;
  }

  void _addToCart(String id) {
    setState(() {
      _cart[id] = (_cart[id] ?? 0) + 1;
    });
  }

  void _removeFromCart(String id) {
    setState(() {
      final current = _cart[id] ?? 0;
      if (current <= 1) {
        _cart.remove(id);
      } else {
        _cart[id] = current - 1;
      }
    });
  }

  void _openProductDetail(_UmkmProduct p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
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
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  p.imagePath,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    p.seller,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF006948),
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: Color(0xFFD97706),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${p.rating} (${p.reviews} ulasan)',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                p.title,
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Karya UMKM sirkular Kecamatan Gebog, Kudus. Dapat dibayar menggunakan Saldo Daur Ulang dengan gratis ongkir wilayah Kudus.',
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12.5,
                  color: Color(0xFF475569),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        wallet.formatRupiah(p.price),
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF006948),
                        ),
                      ),
                      if (p.wasteEquivalent != null)
                        Text(
                          p.wasteEquivalent!,
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      _addToCart(p.id);
                      Navigator.of(ctx).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.add_shopping_cart_rounded, size: 17),
                    label: const Text(
                      'Tambah ke Keranjang',
                      style: TextStyle(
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
      ),
    );
  }

  void _openOrderTrackingAndReviewSheet(MarketplaceOrderModel order) {
    bool isReceived = order.isDelivered;
    int selectedStars = 5;
    final reviewCtr = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: SafeArea(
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
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Status Pesanan UMKM',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          order.id,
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
                  const SizedBox(height: 8),
                  Text(
                    order.summaryTitle,
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                  Text(
                    'Tujuan: ${order.address} • ${order.paymentMethod}',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFBBF7D0)),
                    ),
                    child: Text(
                      isReceived
                          ? 'Pesanan Selesai & Diterima! Berikan ulasan untuk mendapatkan +15 Poin Eco.'
                          : 'Admin telah memvalidasi pesanan & kurir lokal Gebog sedang mengantar paket Anda.',
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF065F46),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (!isReceived)
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () => setSheetState(() => isReceived = true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006948),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Konfirmasi Pesanan Diterima',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    )
                  else ...[
                    const Text(
                      'Beri Ulasan Produk (+15 Poin Eco)',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (i) {
                        final star = i + 1;
                        return IconButton(
                          onPressed: () =>
                              setSheetState(() => selectedStars = star),
                          icon: Icon(
                            star <= selectedStars
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: const Color(0xFFD97706),
                            size: 30,
                          ),
                        );
                      }),
                    ),
                    TextField(
                      controller: reviewCtr,
                      decoration: InputDecoration(
                        hintText: 'Tulis pengalaman belanja produk UMKM...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          wallet.completeOrderWithReview(
                            orderId: order.id,
                            rating: selectedStars,
                            reviewText: reviewCtr.text.trim(),
                          );
                          Navigator.of(ctx).pop();
                          Get.snackbar(
                            'Ulasan Terkirim!',
                            'Pesanan selesai & Anda mendapat +15 Poin Eco!',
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
                        child: const Text(
                          'Kirim Ulasan & Selesaikan',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openCheckoutSheet() {
    if (_cartCount == 0) {
      Get.snackbar(
        'Keranjang Kosong',
        'Pilih produk UMKM terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF131B2E),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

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
              const SizedBox(height: 14),
              const Text(
                'Checkout Produk UMKM',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 10),
              ..._cart.entries.map((e) {
                final p = _products.firstWhere((x) => x.id == e.key);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${e.value}x ${p.title}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF334155),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        wallet.formatRupiah(p.price * e.value),
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Divider(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Alamat Kirim',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Jl. Rahtawu RT 03/02 Gondosari',
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Total Bayar (Saldo Daur Ulang)',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF131B2E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    wallet.formatRupiah(_cartTotal),
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF006948),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    final total = _cartTotal;
                    final firstTitle = _products
                        .firstWhere((x) => x.id == _cart.keys.first)
                        .title;
                    final order = wallet.payMarketplaceOrder(
                      totalAmount: total,
                      summaryTitle: 'Belanja $_cartCount Produk ($firstTitle)',
                    );
                    Navigator.of(ctx).pop();
                    if (order == null) {
                      Get.snackbar(
                        'Saldo Tidak Cukup',
                        'Saldo Anda ${wallet.formatRupiah(wallet.balance.value)}. Tukar sampah untuk menambah saldo!',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: const Color(0xFFDC2626),
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        borderRadius: 12,
                      );
                      return;
                    }
                    setState(() => _cart.clear());
                    _openOrderTrackingAndReviewSheet(order);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006948),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Bayar dengan Saldo Daur Ulang',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 14,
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

  @override
  void dispose() {
    _searchCtr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: const Color(0xFFFAF8FF),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search & Cart Action Bar
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.search_rounded,
                          color: Color(0xFF64748B),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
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
                              hintText: 'Cari produk daur ulang, pupuk...',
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
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: _openCheckoutSheet,
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            Icons.shopping_bag_outlined,
                            color: Color(0xFF131B2E),
                            size: 20,
                          ),
                          if (_cartCount > 0)
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1,
                                ),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFDC2626),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '$_cartCount',
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Saldo Mini Bar
            Obx(
              () => Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF006948),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SALDO DAUR ULANG',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          Text(
                            wallet.formatRupiah(wallet.balance.value),
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => Get.toNamed(Routes.tukar_sampah),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Tukar Sampah ->',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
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
            const SizedBox(height: 14),

            // Promo Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gratis Ongkir Kudus',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF006948),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Bangga Buatan Lokal Gebog!',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Tukar saldo sampahmu dengan aneka karya UMKM sirkular bernilai tinggi.',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            color: Color(0xFF475569),
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF006948),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Product Grid
            const Text(
              'Rekomendasi Terbaik & Karya Pengrajin Gebog',
              style: TextStyle(
                fontFamily: 'Jakarta',
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
              ),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.62,
              ),
              itemCount: products.length,
              itemBuilder: (_, idx) {
                final p = products[idx];
                final qty = _cart[p.id] ?? 0;
                return GestureDetector(
                  onTap: () => _openProductDetail(p),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(p.imagePath, fit: BoxFit.cover),
                            Positioned(
                              left: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF006948),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  p.badge,
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.seller,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 10.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              p.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF131B2E),
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 13,
                                  color: Color(0xFFD97706),
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  '${p.rating} (${p.reviews})',
                                  style: const TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    wallet.formatRupiah(p.price),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF006948),
                                    ),
                                  ),
                                ),
                                if (qty == 0)
                                  InkWell(
                                    onTap: () => _addToCart(p.id),
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF006948),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.add_rounded,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                else
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      InkWell(
                                        onTap: () => _removeFromCart(p.id),
                                        child: Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF1F5F9),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: const Icon(
                                            Icons.remove_rounded,
                                            size: 14,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                        ),
                                        child: Text(
                                          '$qty',
                                          style: const TextStyle(
                                            fontFamily: 'Jakarta',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () => _addToCart(p.id),
                                        child: Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF006948),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: const Icon(
                                            Icons.add_rounded,
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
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
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFFAF8FF),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child: Text(
                        '$_cartCount',
                        style: const TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF85F8C4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Pesanan',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 10.5,
                            color: Colors.white.withValues(alpha: 0.72),
                          ),
                        ),
                        Text(
                          wallet.formatRupiah(_cartTotal),
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _openCheckoutSheet,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Buka Keranjang ->',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
