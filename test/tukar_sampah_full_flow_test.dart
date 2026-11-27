import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/pages/tukar_sampah_page.dart';
import 'package:recycle_skill/routes.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets(
    'Full 7-page Tukar Sampah end-to-end flow: Katalog -> Pickup -> Konfirmasi -> Tiket QR -> Lacak -> Timbangan -> Bukti Sukses',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: Routes.pages,
          home: const TukarSampahPage(),
        ),
      );
      await tester.pumpAndSettle();

      // Step 1: Tukar Sampah Page
      expect(find.text('Tukar Sampah'), findsOneWidget);
      expect(find.text('Lanjutkan Pilihan Pickup'), findsOneWidget);
      await tester.tap(find.text('Lanjutkan Pilihan Pickup'));
      await tester.pumpAndSettle();

      // Step 2: Tiket Pickup Page
      expect(find.text('Pilih Pickup Point Terdekat'), findsOneWidget);
      expect(find.text('Lanjut ke Konfirmasi Penukaran'), findsOneWidget);
      await tester.tap(find.text('Lanjut ke Konfirmasi Penukaran'));
      await tester.pumpAndSettle();

      // Step 3: Konfirmasi Penukaran Sampah Page
      expect(find.text('LANGKAH 3 DARI 3 • KONFIRMASI AKHIR'), findsOneWidget);
      expect(find.text('Ringkasan Penukaran Sampah'), findsOneWidget);
      expect(find.text('Daftar Sampah Bernilai Ekonomi'), findsOneWidget);
      expect(find.text('Pesan Penukaran Sekarang'), findsOneWidget);
      await tester.tap(find.text('Pesan Penukaran Sekarang'));
      await tester.pumpAndSettle();

      // Step 4: Tiket Penyerahan Sampah (QR Pass) Page
      expect(find.text('VERIFIKASI RESMI MITRA'), findsOneWidget);
      expect(find.text('RECYCLESKILL PASS'), findsOneWidget);
      expect(find.text('#RCY-GBG-20261015-089'), findsWidgets);

      // Test Zoom QR modal
      await tester.ensureVisible(find.text('Perbesar QR'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Perbesar QR'));
      await tester.pumpAndSettle();
      expect(find.text('QR Code Penyerahan'), findsOneWidget);
      await tester.tap(find.text('Tutup'));
      await tester.pumpAndSettle();

      // Navigate to Lacak Penjemputan
      await tester.tap(find.text('Buka Peta Penunjuk Arah (Navigasi)'));
      await tester.pumpAndSettle();

      // Step 5: Lacak Penjemputan Page
      expect(find.text('Lacak Penjemputan'), findsOneWidget);
      expect(find.text('Budi Santoso'), findsWidgets);
      expect(find.text('Progres Perjalanan'), findsOneWidget);

      await tester.ensureVisible(
        find.text('Kurir Tiba • Mulai Konfirmasi Timbangan'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kurir Tiba • Mulai Konfirmasi Timbangan'));
      await tester.pumpAndSettle();

      // Step 6: Konfirmasi Timbangan Page
      expect(find.text('Konfirmasi Timbangan'), findsOneWidget);
      expect(find.text('Tera Resmi DLH Kab. Kudus'), findsOneWidget);
      expect(find.text('Hasil Timbang Riil'), findsOneWidget);
      expect(find.text('Setujui & Cairkan Saldo Sekarang'), findsOneWidget);

      await tester.tap(find.text('Setujui & Cairkan Saldo Sekarang'));
      await tester.pumpAndSettle();

      // Step 7: Bukti Penimbangan Sah / Transaksi Sukses Page
      expect(find.text('TRANSAKSI SUKSES'), findsOneWidget);
      expect(find.text('Bukti Penimbangan Sah'), findsOneWidget);
      expect(find.text('Saldo Berhasil Dicairkan!'), findsOneWidget);
      expect(
        find.text('BUKTI SETOR RESMI DLH KABUPATEN KUDUS'),
        findsOneWidget,
      );
      expect(
        find.textContaining('Lihat Dompet Saldo'),
        findsOneWidget,
      );
    },
  );
}
