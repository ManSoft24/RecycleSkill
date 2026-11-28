import 'package:flutter/material.dart';
import 'package:recycle_skill/models/transaksi_sampah/waste_summary_line.dart';

class OfficialReceiptCard extends StatelessWidget {
  final String receiptId;
  final List<WasteSummaryLine> wasteLines;
  final double totalActualKg;
  final int actualSubtotal;
  final int kudusHijauBonus;
  final int totalFinalPayout;
  final String Function(num) formatRupiah;

  const OfficialReceiptCard({
    super.key,
    required this.receiptId,
    required this.wasteLines,
    required this.totalActualKg,
    required this.actualSubtotal,
    required this.kudusHijauBonus,
    required this.totalFinalPayout,
    required this.formatRupiah,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top emerald accent bar
          Container(height: 6, color: const Color(0xFF006948)),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Brand Logo + RESMI DLH
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'image/recycleskill_icon.png',
                      height: 30,
                      fit: BoxFit.contain,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF006948),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'RESMI DLH',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'BUKTI SETOR RESMI DLH KABUPATEN KUDUS',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  receiptId,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF006948),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: Color(0xFFE2E8F0)),
                ),

                // Waktu & Penyetor
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Waktu & Tanggal',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            '15 Okt 2026 • 10:45 WIB',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Penyetor (Warga)',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Tio Wicaksono',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          Text(
                            'RT 03 / RW 02 Gondosari',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Petugas Timbang Lapangan
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F8FC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'image/kurir_budi.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Petugas Timbang Lapangan',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 10.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            Text(
                              'Budi Santoso',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF131B2E),
                              ),
                            ),
                            Text(
                              'ID: KRG-042 (Unit Gebog)',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF006948),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFF006948),
                        size: 20,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFBBF7D0)),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.scale_outlined,
                        size: 14,
                        color: Color(0xFF006948),
                      ),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Tera DLH Kudus Seri #DLH-KDS-992 (Akurasi Presisi ±5g)',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF065F46),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: Color(0xFFE2E8F0)),
                ),

                // Item Breakdown Table
                const Text(
                  'RINCIAN MATERIAL TERVERIFIKASI',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 10),
                ...wasteLines.map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                line.name,
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF131B2E),
                                ),
                              ),
                              Text(
                                '${line.actualKg.toStringAsFixed(1)} kg × ${formatRupiah(line.pricePerKg)}',
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                'Surplus +${line.deltaKg.toStringAsFixed(1)} kg dari estimasi',
                                style: const TextStyle(
                                  fontFamily: 'Jakarta',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF006948),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          formatRupiah(line.actualSubtotal),
                          style: const TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF131B2E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 18, color: Color(0xFFE2E8F0)),
                _ReceiptRow(
                  label: 'Subtotal Bobot Riil',
                  value: '${totalActualKg.toStringAsFixed(1)} kg',
                ),
                const SizedBox(height: 6),
                _ReceiptRow(
                  label: 'Subtotal Nilai Timbangan',
                  value: formatRupiah(actualSubtotal),
                ),
                const SizedBox(height: 6),
                _ReceiptRow(
                  label: 'Bonus Pemilahan Kudus Hijau (+10%)',
                  value: '+${formatRupiah(kudusHijauBonus)}',
                  valueColor: const Color(0xFF006948),
                ),
                const Divider(height: 18, color: Color(0xFFE2E8F0)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Total Nilai Diterima',
                        style: TextStyle(
                          fontFamily: 'Jakarta',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatRupiah(totalFinalPayout),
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

                // Eco Impact Meter
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFBBF7D0)),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Dampak Lingkungan Sesi Ini',
                              style: TextStyle(
                                fontFamily: 'Jakarta',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF064E3B),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Kudus Zero-Waste 2026',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF006948),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _ImpactStat(
                              value: '5.8 kg',
                              label: 'Emisi CO2 ditekan',
                            ),
                          ),
                          Expanded(
                            child: _ImpactStat(
                              value: '32 Liter',
                              label: 'Air diselamatkan',
                            ),
                          ),
                          Expanded(
                            child: _ImpactStat(
                              value: '18 kWh',
                              label: 'Energi dihemat',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Digital Signatures & Audit Stamp
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanda Tangan Warga',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Tio Wicaksono',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF131B2E),
                                  ),
                                ),
                                Text(
                                  'Tervalidasi OTP',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    color: Color(0xFF006948),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Petugas Pengambil',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Budi Santoso',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF131B2E),
                                  ),
                                ),
                                Text(
                                  'ID: KRG-042',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    color: Color(0xFF475569),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 18, color: Color(0xFFE2E8F0)),
                      Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Audit Smart Contract DLH',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                                Text(
                                  'Kudus Circular Ledger #899',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF006948),
                                  ),
                                ),
                                Text(
                                  'Status: Immutable Block #4492',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 10,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 62,
                            height: 62,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF006948).withValues(alpha: 0.5),
                                width: 2,
                              ),
                              color: const Color(0xFFDFF7EC).withValues(alpha: 0.5),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'ORIGINAL',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 7.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF006948),
                                  ),
                                ),
                                Text(
                                  'RESMI',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF004730),
                                  ),
                                ),
                                Text(
                                  'KAB. KUDUS',
                                  style: TextStyle(
                                    fontFamily: 'Jakarta',
                                    fontSize: 6.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF006948),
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ReceiptRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'Jakarta',
              fontSize: 12,
              color: Color(0xFF475569),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Jakarta',
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF131B2E),
          ),
        ),
      ],
    );
  }
}

class _ImpactStat extends StatelessWidget {
  final String value;
  final String label;

  const _ImpactStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Jakarta',
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: Color(0xFF006948),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Jakarta',
            fontSize: 10,
            color: Color(0xFF334155),
          ),
        ),
      ],
    );
  }
}

class ReceiptStickyBottomBar extends StatelessWidget {
  final String walletBalanceText;
  final VoidCallback onViewWallet;
  final VoidCallback onExchangePoints;
  final VoidCallback onBackHome;
  final VoidCallback onReportIssue;
  final VoidCallback onSavePdf;

  const ReceiptStickyBottomBar({
    super.key,
    this.walletBalanceText = 'Rp 125.000',
    required this.onViewWallet,
    required this.onExchangePoints,
    required this.onBackHome,
    required this.onReportIssue,
    required this.onSavePdf,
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
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: onViewWallet,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006948),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.account_balance_wallet_outlined, size: 19),
                  label: Text(
                    'Lihat Dompet Saldo ($walletBalanceText)',
                    style: const TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: onExchangePoints,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFA7F3D0),
                          foregroundColor: const Color(0xFF003824),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.storefront_outlined, size: 17),
                        label: const Text(
                          'Tukar Poin Eco',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: onBackHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF1F5F9),
                          foregroundColor: const Color(0xFF131B2E),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.home_outlined, size: 17),
                        label: const Text(
                          'Kembali Beranda',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 4,
                runSpacing: 4,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: onReportIssue,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.flag_outlined,
                            size: 14,
                            color: Color(0xFF475569),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Laporkan Selisih',
                            style: TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Text(
                    '•',
                    style: TextStyle(color: Color(0xFF94A3B8)),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: onSavePdf,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.download_rounded,
                            size: 14,
                            color: Color(0xFF006948),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Simpan Sebagai PDF',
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
