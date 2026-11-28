import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/components/custom_app_bar.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class MutasiPages extends StatelessWidget {
  final bool isEmbedded;

  const MutasiPages({super.key, this.isEmbedded = false});

  void _openTransferSheet(BuildContext context, WalletController wallet) {
    final recipientCtr = TextEditingController();
    final amountCtr = TextEditingController(text: '25000');
    final noteCtr = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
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
                const Text(
                  'Transfer Saldo Antar Warga',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Saldo tersedia: ${wallet.formatRupiah(wallet.balance.value)}',
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF006948),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: recipientCtr,
                  decoration: InputDecoration(
                    labelText: 'Nama / ID Dompet Penerima',
                    hintText: 'Contoh: Bu Siti (RCY-PAY-77102)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtr,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Nominal Transfer (Min. Rp 5.000)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtr,
                  decoration: InputDecoration(
                    labelText: 'Catatan (Opsional)',
                    hintText: 'Contoh: Iuran kas RT',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      final name = recipientCtr.text.trim();
                      final amt = int.tryParse(
                            amountCtr.text.replaceAll(RegExp(r'[^0-9]'), ''),
                          ) ??
                          0;
                      if (name.isEmpty) {
                        Get.snackbar(
                          'Data Belum Lengkap',
                          'Masukkan nama atau ID penerima.',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFFDC2626),
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                        );
                        return;
                      }
                      final ok = wallet.transferSaldo(
                        amount: amt,
                        recipientName: name,
                        note: noteCtr.text.trim(),
                      );
                      if (!ok) {
                        Get.snackbar(
                          'Transfer Gagal',
                          'Pastikan nominal minimal Rp 5.000 dan saldo mencukupi.',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFFDC2626),
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                        );
                        return;
                      }
                      Navigator.of(ctx).pop();
                      Get.snackbar(
                        'Transfer Berhasil',
                        'Saldo ${wallet.formatRupiah(amt)} terkirim ke $name.',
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
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Kirim Saldo Sekarang',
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
      ),
    );
  }

  void _openTransactionDetail(
    BuildContext context,
    WalletController wallet,
    WalletTransactionItem trx,
  ) {
    final isPositive = trx.amountDelta >= 0;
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
                'Detail Transaksi',
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                trx.title,
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF131B2E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${trx.dateText} • ${trx.statusText}',
                style: const TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),
              const Divider(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Nominal Transaksi',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 13,
                      color: Color(0xFF475569),
                    ),
                  ),
                  Text(
                    trx.amountDelta == 0
                        ? (trx.secondaryRightText ?? '0')
                        : '${isPositive ? '+' : ''}${wallet.formatRupiah(trx.amountDelta)}',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: isPositive
                          ? const Color(0xFF006948)
                          : const Color(0xFF131B2E),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006948),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Tutup Detail',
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final WalletController wallet = getOrPutWalletController();

    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: const Color(0xFFFAF8FF),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, 16, 16, isEmbedded ? 115 : 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'Dompet Saldo',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF85F8C4),
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.verified_rounded,
                                  size: 12,
                                  color: Color(0xFF003824),
                                ),
                                SizedBox(width: 3),
                                Text(
                                  'Terverifikasi',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF003824),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'ID Dompet: RCY-PAY-88219',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Get.snackbar(
                        'Bantuan Dompet',
                        'Saldo hasil setor sampah bebas biaya admin untuk warga Kecamatan Gebog.',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: const Color(0xFF131B2E),
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        borderRadius: 12,
                      );
                    },
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.help_outline_rounded,
                        color: Color(0xFF334155),
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Balance Hero Card
            Obx(
              () => Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF007A55), Color(0xFF005136)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF006948).withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'TOTAL SALDO RECYCLESKILL',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white.withValues(alpha: 0.82),
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: wallet.toggleHideBalance,
                                child: Icon(
                                  wallet.hideBalance.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 16,
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.stars_rounded,
                                size: 13,
                                color: Color(0xFFFDE047),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${wallet.ecoPoints.value} Poin Eco',
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      wallet.hideBalance.value
                          ? 'Rp ••••••'
                          : wallet.formatRupiah(wallet.balance.value),
                      style: const TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.arrow_circle_up_rounded,
                            size: 15,
                            color: Color(0xFF85F8C4),
                          ),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '+Rp 58.920 dari penukaran terakhir (Gebog 01)',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _WalletQuickAction(
                            icon: Icons.shopping_bag_outlined,
                            label: 'Belanja',
                            onTap: () => Get.toNamed(Routes.tukar_hadiah),
                          ),
                        ),
                        Expanded(
                          child: _WalletQuickAction(
                            icon: Icons.account_balance_wallet_outlined,
                            label: 'Cairkan',
                            onTap: () => Get.toNamed(Routes.tarik_tunai),
                          ),
                        ),
                        Expanded(
                          child: _WalletQuickAction(
                            icon: Icons.send_outlined,
                            label: 'Transfer',
                            onTap: () => _openTransferSheet(context, wallet),
                          ),
                        ),
                        Expanded(
                          child: _WalletQuickAction(
                            icon: Icons.receipt_long_outlined,
                            label: 'Riwayat',
                            onTap: () => wallet.selectedFilter.value = 'Semua',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Ringkasan Bulan Ini
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    'Ringkasan Bulan Ini',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: const Text(
                    'Oktober 2026',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF334155),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.trending_up_rounded,
                                size: 15,
                                color: Color(0xFF006948),
                              ),
                              SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'Pendapatan Sampah',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 11.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            wallet.formatRupiah(wallet.monthlyIncome),
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF006948),
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '3x Penukaran',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                            ),
                          ),
                          Text(
                            '${wallet.collectedWasteKg.value} kg terselamatkan',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.storefront_outlined,
                                size: 15,
                                color: Color(0xFF1E3A8A),
                              ),
                              SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'Belanja ke UMKM',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 11.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            wallet.formatRupiah(wallet.monthlyShopping),
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '2 Pesanan Produk',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                            ),
                          ),
                          const Text(
                            'Dukungan sirkular lokal',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10.5,
                              color: Color(0xFF64748B),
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

            // Pencairan Cepat (Instant Cashout)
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
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.bolt_rounded,
                          color: Color(0xFF006948),
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Pencairan Cepat (Instant Cashout)',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13.5,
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
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '0% Biaya',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tarik saldo langsung ke Rekening Bank atau E-Wallet tanpa biaya admin (khusus warga Gebog).',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 12,
                      color: Color(0xFF64748B),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: ['BRI', 'BCA', 'GoPay', 'DANA'].map((bank) {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: bank == 'DANA' ? 0 : 8),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              wallet.preselectedWithdrawBank.value = bank;
                              Get.toNamed(Routes.tarik_tunai);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F8FC),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    bank == 'BRI' || bank == 'BCA'
                                        ? Icons.account_balance_rounded
                                        : Icons.account_balance_wallet_rounded,
                                    size: 18,
                                    color: bank == 'GoPay'
                                        ? const Color(0xFF006948)
                                        : const Color(0xFF1E3A8A),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    bank,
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
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Riwayat Transaksi Header & Filter Chips
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    'Riwayat Transaksi',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => wallet.selectedFilter.value = 'Semua',
                  child: const Text(
                    'Lihat Semua >',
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
            const SizedBox(height: 10),
            Obx(() {
              final selected = wallet.selectedFilter.value;
              return SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: wallet.historyFilters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, idx) {
                    final f = wallet.historyFilters[idx];
                    final active = selected == f;
                    return GestureDetector(
                      onTap: () => wallet.selectedFilter.value = f,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? const Color(0xFF006948)
                              : const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          f,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: active
                                ? Colors.white
                                : const Color(0xFF334155),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
            const SizedBox(height: 12),

            // Transaction List
            Obx(() {
              final items = wallet.filteredTransactions;
              if (items.isEmpty) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: const Center(
                    child: Text(
                      'Belum ada transaksi untuk kategori ini.',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                );
              }
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final trx = items[i];
                  final isPositive = trx.amountDelta >= 0;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _openTransactionDetail(context, wallet, trx),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isPositive
                                ? const Color(0xFFDCFCE7)
                                : const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            trx.type == WalletTransactionType.exchange
                                ? Icons.recycling_rounded
                                : trx.type == WalletTransactionType.withdrawal
                                    ? Icons.account_balance_wallet_outlined
                                    : Icons.shopping_bag_outlined,
                            color: isPositive
                                ? const Color(0xFF006948)
                                : const Color(0xFF1E3A8A),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trx.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF131B2E),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                trx.dateText,
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 3),
                              Wrap(
                                spacing: 4,
                                children: [
                                  Text(
                                    trx.statusText,
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF006948),
                                    ),
                                  ),
                                  if (trx.metaText != null)
                                    Text(
                                      trx.metaText!,
                                      style: const TextStyle(
                                        fontFamily: 'Jakarta',
                                        fontSize: 10.5,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              trx.amountDelta == 0
                                  ? 'Poin'
                                  : '${isPositive ? '+' : ''}${wallet.formatRupiah(trx.amountDelta)}',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: isPositive
                                    ? const Color(0xFF006948)
                                    : const Color(0xFF131B2E),
                              ),
                            ),
                            if (trx.secondaryRightText != null)
                              Text(
                                trx.secondaryRightText!,
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
                },
              );
            }),
            const SizedBox(height: 16),

            // Bottom Promo CTA
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFA7F3D0)),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ingin saldo bertambah lagi?',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Jadwalkan setor sampah daur ulang di menu Tukar.',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            color: Color(0xFF065F46),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => Get.toNamed(Routes.tukar_sampah),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Tukar',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

class _WalletQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _WalletQuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
