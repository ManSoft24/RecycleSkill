import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/tukar_sampah_ctr.dart';
import 'package:recycle_skill/pages/tukar_sampah_page.dart';
import 'package:recycle_skill/routes.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets('TukarSampahPage full flow: render, filter, search, add, subtract, calculate', (WidgetTester tester) async {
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

    // 1. Verify Header & Static elements
    expect(find.text('Tukar Sampah'), findsOneWidget);
    expect(find.text('Kudus Hijau'), findsOneWidget);
    expect(find.text('Harga Sampah Terstandar'), findsOneWidget);
    expect(find.text('Semua Sampah'), findsOneWidget);

    final controller = Get.find<TukarSampahController>();
    expect(controller.selectedCount, 3);
    expect(controller.totalWeight, 9.5);
    expect(controller.estimatedSaldo, 48500);

    // 2. Test Category Filtering
    await tester.tap(find.text('Plastik'));
    await tester.pumpAndSettle();
    expect(controller.selectedCategory.value, 'Plastik');
    expect(find.text('Botol Plastik PET Bening'), findsOneWidget);
    expect(find.text('Botol Plastik HDPE'), findsOneWidget);
    expect(find.text('Kardus Box Cokelat Tebal'), findsNothing);

    // 3. In Plastik category, scroll down slightly and add HDPE
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -200));
    await tester.pumpAndSettle();
    final tambahBtn = find.text('Tambah');
    expect(tambahBtn, findsOneWidget);
    await tester.tap(tambahBtn);
    await tester.pumpAndSettle();
    expect(controller.selectedCount, 4);
    // Verify UI actually updated visually from "Tambah" to stepper "1 kg"
    expect(find.text('Tambah'), findsNothing);
    expect(find.text('1 kg'), findsOneWidget);

    // Scroll back to top
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 200));
    await tester.pumpAndSettle();

    // 4. Return to Semua Sampah
    await tester.tap(find.text('Semua Sampah'));
    await tester.pumpAndSettle();
    expect(find.text('Kardus Box Cokelat Tebal'), findsOneWidget);

    // 5. Test Empty Category ("Elektronik" - exactly user's screenshot condition)
    controller.selectedCategory.value = 'Elektronik';
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada jenis sampah yang cocok'), findsOneWidget);

    // Verify bottom bar is still properly visible and docked at the bottom of the screen
    expect(find.text('Lanjutkan Pilihan Pickup'), findsOneWidget);
    final bottomBarFinder = find.text('Lanjutkan Pilihan Pickup');
    final bottomBarCenter = tester.getCenter(bottomBarFinder);
    expect(bottomBarCenter.dy, greaterThan(800));

    // Reset category to Semua Sampah
    controller.selectedCategory.value = 'Semua Sampah';
    await tester.pumpAndSettle();

    // 6. Test Search
    await tester.enterText(find.byType(TextField), 'jelantah');
    await tester.pumpAndSettle();
    expect(controller.searchQuery.value, 'jelantah');

    // 7. Clear search
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    // 8. Test Stepper Subtract & Add visually on PET (3 kg -> 2 kg -> 3 kg)
    expect(find.text('3 kg'), findsOneWidget);
    final minusIcon = find.byIcon(Icons.remove_rounded);
    expect(minusIcon, findsWidgets);
    await tester.tap(minusIcon.first);
    await tester.pumpAndSettle();
    expect(controller.getQuantity('pet_bening'), 2.0);
    expect(find.text('2 kg'), findsOneWidget);

    final plusIcon = find.byIcon(Icons.add_rounded);
    await tester.tap(plusIcon.first);
    await tester.pumpAndSettle();
    expect(controller.getQuantity('pet_bening'), 3.0);
    expect(find.text('3 kg'), findsOneWidget);

    // 9. Test CTA Button navigation to TiketPickupPage
    await tester.tap(find.text('Lanjutkan Pilihan Pickup'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Pickup Point Terdekat'), findsOneWidget);
  });
}
