import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/pages/main_menu_pages.dart';
import 'package:recycle_skill/routes.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets(
    'All interactive features across every tab, AppBar, Wallet, Course+Certificate, and Marketplace+OrderReview work end-to-end',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        GetMaterialApp(
          getPages: Routes.pages,
          home: MainManuPages(),
        ),
      );
      await tester.pumpAndSettle();

      // 0. Test CustomAppBar Notifications & Live Chat
      await tester.tap(find.byIcon(Icons.notifications_none_rounded).first);
      await tester.pumpAndSettle();
      expect(find.text('Notifikasi RecycleSkill'), findsOneWidget);
      await tester.tap(find.text('Tandai Dibaca'));
      await tester.pumpAndSettle();
      Navigator.of(tester.element(find.text('Notifikasi RecycleSkill'))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.chat_bubble_outline_rounded).first);
      await tester.pumpAndSettle();
      expect(find.text('Budi Santoso • Kurir & CS Gebog'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField).last,
        'Sampah sudah di teras pak',
      );
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Sampah sudah di teras pak'), findsOneWidget);
      Navigator.of(
        tester.element(find.text('Budi Santoso • Kurir & CS Gebog')),
      ).pop();
      await tester.pumpAndSettle();

      // 1. Tab 0: Home
      expect(find.text('Dummy'), findsNothing);
      expect(find.text('Pickup Berikutnya'), findsOneWidget);

      // 2. Tab 1: Tukar Sampah
      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Dummy'), findsNothing);
      expect(find.text('Lanjutkan Pilihan Pickup'), findsOneWidget);

      // 3. Tab 2: Peta Penjemputan
      await tester.tap(find.byIcon(Icons.map_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Peta Penjemputan'), findsOneWidget);
      await tester.tap(find.text('Gobog'));
      await tester.pumpAndSettle();
      expect(find.text('Pickup Point Gebog 01'), findsOneWidget);
      await tester.tap(find.text('Lihat Profil'));
      await tester.pumpAndSettle();
      expect(find.text('Jadwalkan Pickup'), findsOneWidget);
      Navigator.of(tester.element(find.text('Jadwalkan Pickup'))).pop();
      await tester.pumpAndSettle();

      // 4. Tab 3: Dompet Saldo -> Detail Transaksi + Transfer + Tarik Tunai
      await tester.tap(find.byIcon(Icons.receipt_long_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Dompet Saldo'), findsOneWidget);

      final wallet = Get.find<WalletController>();
      expect(wallet.balance.value, 125000);

      // Test Transfer Antar Warga
      await tester.tap(find.text('Transfer'));
      await tester.pumpAndSettle();
      expect(find.text('Transfer Saldo Antar Warga'), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'Bu Siti');
      await tester.tap(find.text('Kirim Saldo Sekarang'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(wallet.balance.value, 100000); // 125000 - 25000

      // Test Tarik Tunai (including Add Account + Withdraw)
      await tester.tap(find.text('Cairkan'));
      await tester.pumpAndSettle();
      expect(find.text('Tarik Tunai Saldo'), findsOneWidget);
      await tester.tap(find.text('Rp 25.000'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Konfirmasi Tarik Tunai'));
      await tester.pumpAndSettle();
      expect(find.text('Pencairan Berhasil!'), findsOneWidget);
      expect(wallet.balance.value, 75000);
      await tester.tap(find.text('Selesai'));
      await tester.pumpAndSettle();

      // 5. Tab 4: Profile -> Kursus -> Detail Kursus -> Ruang Belajar & Sertifikat
      await tester.tap(find.byIcon(Icons.person_outline_rounded));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Kursus Saya'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kursus Saya'));
      await tester.pumpAndSettle();
      expect(find.text('Kursus Populer di Gebog'), findsOneWidget);

      await tester.ensureVisible(find.text('Ikuti Kelas').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ikuti Kelas').first);
      await tester.pumpAndSettle();
      expect(find.text('Detail Kursus'), findsOneWidget);
      await tester.tap(find.text('Daftar Kelas Sekarang'));
      await tester.pumpAndSettle();
      expect(find.text('Pendaftaran Berhasil!'), findsOneWidget);
      await tester.tap(find.text('Akses Ruang Belajar'));
      await tester.pumpAndSettle();

      // Ruang Belajar & E-Certificate unlock
      expect(find.text('Ruang Belajar & Sertifikat'), findsOneWidget);
      await tester.ensureVisible(find.text('Selesaikan Semua Modul'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Selesaikan Semua Modul'));
      await tester.pumpAndSettle();
      expect(find.text('E-SERTIFIKAT RESMI DLH KUDUS'), findsOneWidget);
      expect(find.text('Unduh E-Sertifikat PDF'), findsOneWidget);

      Get.back(); // back to Detail Kursus
      await tester.pumpAndSettle();
      Get.back(); // back to Kursus
      await tester.pumpAndSettle();
      Get.back(); // back to MainMenu
      await tester.pumpAndSettle();

      // 6. Marketplace UMKM -> Product Detail -> Checkout -> Order Delivered + Review (+15 Poin)
      Get.toNamed(Routes.tukar_hadiah);
      await tester.pumpAndSettle();
      expect(find.text('Bangga Buatan Lokal Gebog!'), findsOneWidget);
      await tester.tap(find.text('Buka Keranjang ->'));
      await tester.pumpAndSettle();
      expect(find.text('Checkout Produk UMKM'), findsOneWidget);
      await tester.tap(find.text('Bayar dengan Saldo Daur Ulang'));
      await tester.pumpAndSettle();

      // Order Status & Review Sheet
      expect(find.text('Status Pesanan UMKM'), findsOneWidget);
      expect(wallet.balance.value, 12000); // 75000 - 63000
      await tester.tap(find.text('Konfirmasi Pesanan Diterima'));
      await tester.pumpAndSettle();
      expect(find.text('Beri Ulasan Produk (+15 Poin Eco)'), findsOneWidget);
      final pointsBeforeReview = wallet.ecoPoints.value;
      await tester.tap(find.text('Kirim Ulasan & Selesaikan'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(wallet.ecoPoints.value, pointsBeforeReview + 15);
    },
  );
}
