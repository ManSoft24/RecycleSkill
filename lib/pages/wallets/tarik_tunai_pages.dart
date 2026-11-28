import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';

class TarikTunaiPages extends StatefulWidget {
  const TarikTunaiPages({super.key});

  @override
  State<TarikTunaiPages> createState() => _TarikTunaiPagesState();
}

class _TarikTunaiPagesState extends State<TarikTunaiPages> {
  final WalletController wallet = getOrPutWalletController();
  late final TextEditingController _amountCtr;

  int _modeIndex = 0; // 0: Transfer Bank / E-Wallet, 1: Tunai di Pos Gebog
  late String _selectedAccountCode;
  int _amount = 100000;
  bool _isAgreed = true;

  void _openAddAccountDialog() {
    String selectedBank = 'Mandiri';
    final numberCtr = TextEditingController();
    final ownerCtr = TextEditingController(text: 'an. Tio Wicaksono');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Tambah Rekening / E-Wallet',
            style: TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedBank,
                decoration: InputDecoration(
                  labelText: 'Bank / E-Wallet',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: const ['Mandiri', 'BNI', 'OVO', 'ShopeePay']
                    .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => selectedBank = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: numberCtr,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Nomor Rekening / HP',
                  hintText: 'Contoh: 081299887766',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: ownerCtr,
                decoration: InputDecoration(
                  labelText: 'Nama Pemilik',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final num = numberCtr.text.trim();
                if (num.length < 4) return;
                final masked = num.length > 4
                    ? '•••• ${num.substring(num.length - 4)}'
                    : num;
                wallet.addWithdrawAccount(
                  code: selectedBank.toUpperCase().substring(0, 3),
                  name: selectedBank,
                  number: masked,
                  owner: ownerCtr.text.trim(),
                );
                setState(() {
                  _selectedAccountCode =
                      selectedBank.toUpperCase().substring(0, 3);
                });
                Navigator.of(ctx).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006948),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _selectedAccountCode = wallet.preselectedWithdrawBank.value;
    if (wallet.balance.value < _amount) {
      _amount = wallet.balance.value >= 20000 ? wallet.balance.value : 20000;
    }
    _amountCtr = TextEditingController(text: _formatNumber(_amount));
  }

  @override
  void dispose() {
    _amountCtr.dispose();
    super.dispose();
  }

  String _formatNumber(int value) {
    final str = value.toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return str.replaceAllMapped(reg, (m) => '${m[1]}.');
  }

  void _setAmount(int value) {
    setState(() {
      _amount = value;
      _amountCtr.text = _formatNumber(value);
    });
  }

  void _onConfirmWithdraw() {
    if (!_isAgreed) {
      Get.snackbar(
        'Persetujuan Diperlukan',
        'Centang syarat & ketentuan pencairan terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF92400E),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    if (_amount < 20000) {
      Get.snackbar(
        'Nominal Minimum',
        'Minimal tarik tunai adalah Rp 20.000.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    if (_amount > wallet.balance.value) {
      Get.snackbar(
        'Saldo Tidak Cukup',
        'Saldo tersedia saat ini ${wallet.formatRupiah(wallet.balance.value)}.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    final acc = wallet.withdrawAccounts.firstWhere(
      (a) => a.code == _selectedAccountCode,
      orElse: () => wallet.withdrawAccounts.first,
    );
    final destination = _modeIndex == 0
        ? '${acc.name} (${acc.number})'
        : 'Tunai di Pos Balai Desa Gondosari';

    final ok = wallet.withdraw(amount: _amount, destinationLabel: destination);
    if (!ok) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Color(0xFF006948)),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Pencairan Berhasil!',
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
          'Dana sebesar ${wallet.formatRupiah(_amount)} sedang diproses instan ke $destination tanpa potongan (+10 Poin Eco).',
          style: const TextStyle(fontFamily: 'Jakarta', fontSize: 13, height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF006948),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Selesai',
              style: TextStyle(fontFamily: 'Jakarta', fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                          'Tarik Tunai Saldo',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                        Text(
                          '• Bebas Biaya Admin (Warga Gebog)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF006948),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Balance Card
                    Obx(
                      () => Container(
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
                              alignment: WrapAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(9999),
                                  ),
                                  child: const Text(
                                    'Saldo Tabungan Sampah',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(9999),
                                  ),
                                  child: Text(
                                    '${wallet.ecoPoints.value} Poin Eco',
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFFDE047),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'TOTAL TERSEDIA',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              wallet.formatRupiah(wallet.balance.value),
                              style: const TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Min. tarik Rp 20.000 • Maks. Rp 5.000.000/hari',
                                style: TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11.5,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Mode Toggle
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _ModeTab(
                              label: 'Transfer Bank / E-Wallet',
                              icon: Icons.account_balance_rounded,
                              active: _modeIndex == 0,
                              onTap: () => setState(() => _modeIndex = 0),
                            ),
                          ),
                          Expanded(
                            child: _ModeTab(
                              label: 'Tunai di Pos Gebog',
                              icon: Icons.payments_outlined,
                              active: _modeIndex == 1,
                              onTap: () => setState(() => _modeIndex = 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Nominal Input Card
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                child: Text(
                                  'Nominal Pencairan',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF131B2E),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => _setAmount(wallet.balance.value),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'Tarik Semua Saldo',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF006948),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF6F8FC),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: Row(
                              children: [
                                const Text(
                                  'Rp',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _amountCtr,
                                    keyboardType: TextInputType.number,
                                    onChanged: (v) {
                                      final clean = v.replaceAll(RegExp(r'[^0-9]'), '');
                                      setState(() {
                                        _amount = int.tryParse(clean) ?? 0;
                                      });
                                    },
                                    style: const TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF131B2E),
                                    ),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      hintText: '0',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: {25000, 50000, 100000, wallet.balance.value}
                                .map((preset) {
                              final selected = _amount == preset;
                              return GestureDetector(
                                onTap: () => _setAmount(preset),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? const Color(0xFF006948)
                                        : const Color(0xFFF6F8FC),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: selected
                                          ? const Color(0xFF006948)
                                          : const Color(0xFFE2E8F0),
                                    ),
                                  ),
                                  child: Text(
                                    wallet.formatRupiah(preset),
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: selected
                                          ? Colors.white
                                          : const Color(0xFF334155),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Destination Accounts
                    if (_modeIndex == 0) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Text(
                              'Rekening & E-Wallet Terdaftar',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF131B2E),
                              ),
                            ),
                          ),
                          const Text(
                            'Terverifikasi',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF006948),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () => Column(
                          children: [
                            ...wallet.withdrawAccounts.map((acc) {
                              final selected = _selectedAccountCode == acc.code;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: () => setState(
                                    () => _selectedAccountCode = acc.code,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: selected
                                            ? const Color(0xFF006948)
                                            : const Color(0xFFE2E8F0),
                                        width: selected ? 1.5 : 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEEF2FF),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Center(
                                            child: Text(
                                              acc.code,
                                              style: const TextStyle(
                                                fontFamily: 'Jakarta',
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      acc.name,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        fontFamily: 'Jakarta',
                                                        fontSize: 13.5,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color:
                                                            Color(0xFF131B2E),
                                                      ),
                                                    ),
                                                  ),
                                                  if (acc.isPrimary) ...[
                                                    const SizedBox(width: 6),
                                                    Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 6,
                                                        vertical: 2,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: const Color(
                                                          0xFFDCFCE7,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                      ),
                                                      child: const Text(
                                                        'Utama',
                                                        style: TextStyle(
                                                          fontFamily: 'Jakarta',
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: Color(
                                                            0xFF006948,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                '${acc.number} • ${acc.owner}',
                                                style: const TextStyle(
                                                  fontFamily: 'Jakarta',
                                                  fontSize: 11.5,
                                                  color: Color(0xFF64748B),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          selected
                                              ? Icons.check_circle_rounded
                                              : Icons
                                                  .radio_button_unchecked_rounded,
                                          color: selected
                                              ? const Color(0xFF006948)
                                              : const Color(0xFFCBD5E1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: OutlinedButton.icon(
                                onPressed: _openAddAccountDialog,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF006948),
                                  side: const BorderSide(
                                    color: Color(0xFFCBD5E1),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                icon: const Icon(Icons.add_rounded, size: 18),
                                label: const Text(
                                  'Tambah Rekening / E-Wallet Baru',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFA7F3D0)),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ambil Tunai di Pos Balai Desa Gondosari',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF064E3B),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Tunjukkan kode penarikan kepada petugas bendahara Bank Sampah Gebog pada jam operasional 08.00 - 12.00 WIB.',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12,
                                color: Color(0xFF065F46),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),

                    // Breakdown Summary
                    Obx(() {
                      final remaining = (wallet.balance.value - _amount).clamp(0, 999999999);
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
                                  child: Text(
                                    'Rincian Penarikan Saldo',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF131B2E),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Proses Instan',
                                    style: TextStyle(
                                      fontFamily: 'Jakarta',
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF006948),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _SummaryRow('Nominal Penarikan', wallet.formatRupiah(_amount)),
                            const SizedBox(height: 6),
                            const _SummaryRow('Biaya Layanan Admin', 'GRATIS', isGreen: true),
                            const SizedBox(height: 6),
                            const _SummaryRow('Bonus Loyalitas Sirkular', '+10 Poin Eco', isGreen: true),
                            const SizedBox(height: 6),
                            const _SummaryRow('Estimasi Waktu Tiba', 'Real-time (1 - 5 Menit)'),
                            const Divider(height: 18, color: Color(0xFFE2E8F0)),
                            _SummaryRow(
                              'Sisa Saldo Aplikasi',
                              wallet.formatRupiah(remaining),
                              isBold: true,
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 12),

                    // Terms Checkbox
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _isAgreed = !_isAgreed),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              _isAgreed
                                  ? Icons.check_box_rounded
                                  : Icons.check_box_outline_blank_rounded,
                              color: _isAgreed
                                  ? const Color(0xFF006948)
                                  : const Color(0xFF94A3B8),
                              size: 22,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Saya menyetujui Syarat & Ketentuan pencairan saldo tabungan daur ulang Kecamatan Gebog.',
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Dana Ditransfer',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          Text(
                            wallet.formatRupiah(_amount),
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Tanpa Potongan',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF006948),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _onConfirmWithdraw,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006948),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.lock_outline_rounded, size: 18),
                    label: const Text(
                      'Konfirmasi Tarik Tunai',
                      style: TextStyle(
                        fontFamily: 'Jakarta',
                        fontSize: 14.5,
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

class _ModeTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _ModeTab({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: active ? const Color(0xFF006948) : const Color(0xFF64748B),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Jakarta',
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: active ? const Color(0xFF006948) : const Color(0xFF64748B),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isGreen;
  final bool isBold;

  const _SummaryRow(
    this.label,
    this.value, {
    this.isGreen = false,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Jakarta',
              fontSize: isBold ? 13 : 12,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
              color: const Color(0xFF475569),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Jakarta',
            fontSize: isBold ? 14 : 12.5,
            fontWeight: FontWeight.w800,
            color: isGreen ? const Color(0xFF006948) : const Color(0xFF131B2E),
          ),
        ),
      ],
    );
  }
}
