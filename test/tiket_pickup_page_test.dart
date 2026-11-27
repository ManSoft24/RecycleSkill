import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/tiket_pickup_ctr.dart';
import 'package:recycle_skill/pages/tiket_pickup_page.dart';
import 'package:recycle_skill/routes.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets('TiketPickupPage full flow: render, map interaction, card select, date time, filter, sticky bottom bar', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: Routes.pages,
        home: const TiketPickupPage(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Verify Stepper and Page Header
    expect(find.text('LANGKAH 2 DARI 3 • PILIH TITIK & WAKTU'), findsOneWidget);
    expect(find.text('65% Selesai'), findsOneWidget);
    expect(find.text('Resmi DLH Kudus'), findsOneWidget);
    expect(find.text('Pilih Pickup Point Terdekat'), findsOneWidget);

    // 2. Verify Map Preview Card
    expect(find.text('3 Titik Drop Aktif'), findsOneWidget);
    expect(find.text('Jl. Rahtawu RT 02'), findsOneWidget);
    expect(find.text('Kamu'), findsOneWidget);
    expect(find.text('1,2 km dari posisimu'), findsOneWidget);
    expect(find.text('Buka Rute'), findsOneWidget);

    final controller = Get.find<TiketPickupController>();
    expect(controller.selectedPointId.value, 'gebog_01');
    expect(controller.selectedDateId.value, 'date_1');
    expect(controller.selectedTimeId.value, 'time_1');

    // 3. Verify Bottom Bar initial text and position
    expect(find.text('Lanjut ke Konfirmasi Penukaran'), findsOneWidget);
    final bottomBarFinder = find.text('Lanjut ke Konfirmasi Penukaran');
    final bottomBarCenter = tester.getCenter(bottomBarFinder);
    expect(bottomBarCenter.dy, greaterThan(800));

    // 4. Test Selecting "Semua Desa" to see all cards
    await tester.tap(find.text('Semua Desa'));
    await tester.pumpAndSettle();
    expect(controller.selectedVillage.value, 'Semua Desa');

    // Scroll down to see list of cards
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('Pickup Point Gebog 02 — Lapangan Besito'), findsOneWidget);
    await tester.tap(find.text('Pickup Point Gebog 02 — Lapangan Besito'));
    await tester.pumpAndSettle();
    expect(controller.selectedPointId.value, 'gebog_02');

    // 5. Test selecting Date 2 (17 Okt, Sabtu)
    await tester.ensureVisible(find.text('17 Okt'));
    await tester.pumpAndSettle();
    expect(find.text('17 Okt'), findsOneWidget);
    await tester.tap(find.text('17 Okt'));
    await tester.pumpAndSettle();
    expect(controller.selectedDateId.value, 'date_2');

    // 6. Test selecting Time Slot 2 (10.00 - 12.00 WIB)
    await tester.ensureVisible(find.text('10.00 - 12.00 WIB'));
    await tester.pumpAndSettle();
    expect(find.text('10.00 - 12.00 WIB'), findsOneWidget);
    await tester.tap(find.text('10.00 - 12.00 WIB'));
    await tester.pumpAndSettle();
    expect(controller.selectedTimeId.value, 'time_2');

    // Verify summary bottom bar updated reactively
    expect(controller.bottomBarSummaryText, contains('Lapangan Besito'));
    expect(controller.bottomBarSummaryText, contains('17 Okt'));

    // 7. Test CTA Button and settle timers
    await tester.tap(find.text('Lanjut ke Konfirmasi Penukaran'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
