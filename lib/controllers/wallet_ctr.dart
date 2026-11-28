import 'package:get/get.dart';

enum WalletTransactionType { exchange, shopping, withdrawal, course, transfer }

class WalletTransactionItem {
  final String id;
  final String title;
  final String dateText;
  final String statusText;
  final String? metaText;
  final int amountDelta;
  final String? secondaryRightText;
  final WalletTransactionType type;

  const WalletTransactionItem({
    required this.id,
    required this.title,
    required this.dateText,
    required this.statusText,
    this.metaText,
    required this.amountDelta,
    this.secondaryRightText,
    required this.type,
  });
}

class AppNotificationItem {
  final String id;
  final String title;
  final String body;
  final String timeText;
  final bool isUnread;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeText,
    this.isUnread = true,
  });

  AppNotificationItem copyWith({bool? isUnread}) {
    return AppNotificationItem(
      id: id,
      title: title,
      body: body,
      timeText: timeText,
      isUnread: isUnread ?? this.isUnread,
    );
  }
}

class ChatMessageItem {
  final String sender;
  final String text;
  final String timeText;
  final bool isUser;

  const ChatMessageItem({
    required this.sender,
    required this.text,
    required this.timeText,
    required this.isUser,
  });
}

class WithdrawAccountModel {
  final String code;
  final String name;
  final String number;
  final String owner;
  final bool isPrimary;

  const WithdrawAccountModel({
    required this.code,
    required this.name,
    required this.number,
    required this.owner,
    this.isPrimary = false,
  });
}

class MarketplaceOrderModel {
  final String id;
  final String summaryTitle;
  final String address;
  final String paymentMethod;
  final int totalAmount;
  final bool isDelivered;
  final int? rating;
  final String? reviewText;

  const MarketplaceOrderModel({
    required this.id,
    required this.summaryTitle,
    required this.address,
    required this.paymentMethod,
    required this.totalAmount,
    this.isDelivered = false,
    this.rating,
    this.reviewText,
  });

  MarketplaceOrderModel copyWith({
    bool? isDelivered,
    int? rating,
    String? reviewText,
  }) {
    return MarketplaceOrderModel(
      id: id,
      summaryTitle: summaryTitle,
      address: address,
      paymentMethod: paymentMethod,
      totalAmount: totalAmount,
      isDelivered: isDelivered ?? this.isDelivered,
      rating: rating ?? this.rating,
      reviewText: reviewText ?? this.reviewText,
    );
  }
}

class WalletController extends GetxController {
  final RxInt balance = 125000.obs;
  final RxInt ecoPoints = 450.obs;
  final RxInt weeklyEcoPoints = 35.obs;
  final RxDouble collectedWasteKg = 32.5.obs;
  final RxInt savedTrees = 3.obs;
  final RxBool hideBalance = false.obs;

  final RxString selectedFilter = 'Semua'.obs;
  final RxSet<String> enrolledCourseIds = <String>{}.obs;
  final RxSet<String> bookmarkedCourseIds = <String>{}.obs;
  final RxSet<String> unlockedVideoIds = <String>{'pot_pet'}.obs;
  final RxMap<String, Set<int>> completedModulesByCourse =
      <String, Set<int>>{}.obs;
  final RxString preselectedWithdrawBank = 'BRI'.obs;

  final List<String> historyFilters = const [
    'Semua',
    'Penukaran Sampah',
    'Belanja UMKM',
    'Penarikan',
  ];

  final RxList<WithdrawAccountModel> withdrawAccounts = <WithdrawAccountModel>[
    const WithdrawAccountModel(
      code: 'BRI',
      name: 'Bank BRI',
      number: '•••• 4028',
      owner: 'an. Tio Wicaksono',
      isPrimary: true,
    ),
    const WithdrawAccountModel(
      code: 'DANA',
      name: 'DANA Dompet Digital',
      number: '0812-3456-••••',
      owner: 'an. Tio W.',
    ),
    const WithdrawAccountModel(
      code: 'BCA',
      name: 'Bank BCA',
      number: '•••• 9921',
      owner: 'an. Tio Wicaksono',
    ),
    const WithdrawAccountModel(
      code: 'GoPay',
      name: 'GoPay Indonesia',
      number: '0812-3456-••••',
      owner: 'an. Tio W.',
    ),
  ].obs;

  final RxList<WalletTransactionItem> transactions = <WalletTransactionItem>[
    const WalletTransactionItem(
      id: 'trx_1',
      title: 'Penukaran Sampah - Pickup Point Gebog 01',
      dateText: '15 Okt 2026, 09.30 WIB',
      statusText: 'Berhasil • Terverifikasi',
      metaText: '• 10.7 kg',
      amountDelta: 58920,
      secondaryRightText: '+15 Poin',
      type: WalletTransactionType.exchange,
    ),
    const WalletTransactionItem(
      id: 'trx_2',
      title: 'Belanja Tumbler Bambu Ukir Besito',
      dateText: '12 Okt 2026, 14.15 WIB',
      statusText: 'Selesai',
      amountDelta: -45000,
      secondaryRightText: 'Karya Pengrajin',
      type: WalletTransactionType.shopping,
    ),
    const WalletTransactionItem(
      id: 'trx_3',
      title: 'Penukaran Sampah - Pickup Point Besito',
      dateText: '08 Okt 2026, 10.00 WIB',
      statusText: 'Berhasil',
      metaText: '• 12.2 kg',
      amountDelta: 66580,
      secondaryRightText: '+18 Poin',
      type: WalletTransactionType.exchange,
    ),
    const WalletTransactionItem(
      id: 'trx_4',
      title: 'Cashout ke DANA (0812-xxxx-8890)',
      dateText: '02 Okt 2026, 16.45 WIB',
      statusText: 'Selesai',
      amountDelta: -55000,
      secondaryRightText: 'Bebas Biaya',
      type: WalletTransactionType.withdrawal,
    ),
  ].obs;

  final RxList<AppNotificationItem> notifications = <AppNotificationItem>[
    const AppNotificationItem(
      id: 'n1',
      title: 'Saldo Masuk +Rp 58.920',
      body: 'Penimbangan sampah di Pickup Point Gebog 01 telah diverifikasi IoT DLH.',
      timeText: '15 Okt • 09.30 WIB',
    ),
    const AppNotificationItem(
      id: 'n2',
      title: 'Jadwal Pickup Aktif',
      body: 'Kurir Budi Santoso dijadwalkan menjemput di Jl. Rahtawu RT 03/02.',
      timeText: '15 Okt • 08.00 WIB',
    ),
    const AppNotificationItem(
      id: 'n3',
      title: 'Bonus Standar Kudus Hijau +10%',
      body: 'Pilah sampah bersih & kering untuk klaim bonus otomatis saat timbang.',
      timeText: '14 Okt • 18.00 WIB',
      isUnread: false,
    ),
  ].obs;

  final RxList<ChatMessageItem> chatMessages = <ChatMessageItem>[
    const ChatMessageItem(
      sender: 'Budi Santoso (Kurir Gebog)',
      text: 'Halo Pak Tio, saya siap menuju Jl. Rahtawu RT 03/RW 02. Mohon sampah sudah disiapkan di teras ya.',
      timeText: '08.26 WIB',
      isUser: false,
    ),
  ].obs;

  final RxList<MarketplaceOrderModel> orders = <MarketplaceOrderModel>[].obs;

  int get unreadNotificationCount =>
      notifications.where((n) => n.isUnread).length;

  void markAllNotificationsRead() {
    for (int i = 0; i < notifications.length; i++) {
      notifications[i] = notifications[i].copyWith(isUnread: false);
    }
  }

  void addNotification(String title, String body) {
    notifications.insert(
      0,
      AppNotificationItem(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        body: body,
        timeText: 'Baru saja',
        isUnread: true,
      ),
    );
  }

  void sendChatMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    chatMessages.add(
      ChatMessageItem(
        sender: 'Anda',
        text: trimmed,
        timeText: 'Baru saja',
        isUser: true,
      ),
    );
    chatMessages.add(
      const ChatMessageItem(
        sender: 'Budi Santoso (Kurir Gebog)',
        text: 'Siap Pak, pesan diterima! Saya segera menuju lokasi dengan timbangan digital DLH.',
        timeText: 'Baru saja',
        isUser: false,
      ),
    );
  }

  List<WalletTransactionItem> get filteredTransactions {
    switch (selectedFilter.value) {
      case 'Penukaran Sampah':
        return transactions
            .where((t) => t.type == WalletTransactionType.exchange)
            .toList();
      case 'Belanja UMKM':
        return transactions
            .where((t) =>
                t.type == WalletTransactionType.shopping ||
                t.type == WalletTransactionType.course)
            .toList();
      case 'Penarikan':
        return transactions
            .where((t) =>
                t.type == WalletTransactionType.withdrawal ||
                t.type == WalletTransactionType.transfer)
            .toList();
      default:
        return transactions.toList();
    }
  }

  int get monthlyIncome => transactions
      .where((t) => t.amountDelta > 0)
      .fold(0, (sum, t) => sum + t.amountDelta);

  int get monthlyShopping => transactions
      .where((t) => t.type == WalletTransactionType.shopping)
      .fold(0, (sum, t) => sum + t.amountDelta.abs());

  void toggleHideBalance() => hideBalance.value = !hideBalance.value;

  void addWithdrawAccount({
    required String code,
    required String name,
    required String number,
    required String owner,
  }) {
    withdrawAccounts.add(
      WithdrawAccountModel(
        code: code,
        name: name,
        number: number,
        owner: owner,
      ),
    );
  }

  void recordWastePayout({
    required int amount,
    required int points,
    required double weightKg,
    required String pointName,
  }) {
    balance.value += amount;
    ecoPoints.value += points;
    weeklyEcoPoints.value += points;
    collectedWasteKg.value =
        double.parse((collectedWasteKg.value + weightKg).toStringAsFixed(1));
    transactions.insert(
      0,
      WalletTransactionItem(
        id: 'trx_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Penukaran Sampah - $pointName',
        dateText: '15 Okt 2026, 10.45 WIB',
        statusText: 'Berhasil • Terverifikasi IoT',
        metaText: '• ${weightKg.toStringAsFixed(1)} kg',
        amountDelta: amount,
        secondaryRightText: '+$points Poin',
        type: WalletTransactionType.exchange,
      ),
    );
    addNotification(
      'Saldo Cair +${formatRupiah(amount)}',
      'Penukaran sampah di $pointName berhasil diverifikasi (+$points Poin Eco).',
    );
  }

  bool withdraw({
    required int amount,
    required String destinationLabel,
  }) {
    if (amount < 20000 || amount > balance.value) return false;
    balance.value -= amount;
    ecoPoints.value += 10;
    transactions.insert(
      0,
      WalletTransactionItem(
        id: 'wd_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Cashout ke $destinationLabel',
        dateText: 'Baru saja',
        statusText: 'Berhasil • Instan',
        amountDelta: -amount,
        secondaryRightText: 'Bebas Biaya',
        type: WalletTransactionType.withdrawal,
      ),
    );
    addNotification(
      'Pencairan ${formatRupiah(amount)} Berhasil',
      'Dana dikirim ke $destinationLabel tanpa potongan (+10 Poin Eco).',
    );
    return true;
  }

  bool transferSaldo({
    required int amount,
    required String recipientName,
    String note = '',
  }) {
    if (amount < 5000 || amount > balance.value) return false;
    balance.value -= amount;
    transactions.insert(
      0,
      WalletTransactionItem(
        id: 'trf_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Transfer ke $recipientName',
        dateText: 'Baru saja',
        statusText: note.isEmpty ? 'Berhasil' : 'Berhasil • $note',
        amountDelta: -amount,
        secondaryRightText: 'Antar Warga',
        type: WalletTransactionType.transfer,
      ),
    );
    addNotification(
      'Transfer ${formatRupiah(amount)} Terkirim',
      'Saldo berhasil dikirim ke $recipientName.',
    );
    return true;
  }

  MarketplaceOrderModel? payMarketplaceOrder({
    required int totalAmount,
    required String summaryTitle,
    String address = 'Jl. Rahtawu RT 03/02 Gondosari, Gebog, Kudus',
    String paymentMethod = 'Saldo Daur Ulang',
  }) {
    final isBalancePay = paymentMethod == 'Saldo Daur Ulang';
    if (totalAmount <= 0 || (isBalancePay && totalAmount > balance.value)) {
      return null;
    }
    if (isBalancePay) {
      balance.value -= totalAmount;
    }
    final order = MarketplaceOrderModel(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch % 100000}',
      summaryTitle: summaryTitle,
      address: address,
      paymentMethod: paymentMethod,
      totalAmount: totalAmount,
    );
    orders.insert(0, order);
    transactions.insert(
      0,
      WalletTransactionItem(
        id: 'ord_${DateTime.now().millisecondsSinceEpoch}',
        title: summaryTitle,
        dateText: 'Baru saja',
        statusText: 'Diproses UMKM',
        amountDelta: isBalancePay ? -totalAmount : 0,
        secondaryRightText: paymentMethod,
        type: WalletTransactionType.shopping,
      ),
    );
    addNotification(
      'Pesanan UMKM Diterima',
      '$summaryTitle sedang disiapkan oleh pengrajin Gebog.',
    );
    return order;
  }

  void completeOrderWithReview({
    required String orderId,
    required int rating,
    required String reviewText,
  }) {
    final idx = orders.indexWhere((o) => o.id == orderId);
    if (idx != -1) {
      orders[idx] = orders[idx].copyWith(
        isDelivered: true,
        rating: rating,
        reviewText: reviewText,
      );
      ecoPoints.value += 15;
      addNotification(
        'Ulasan Terkirim (+15 Poin Eco)',
        'Terima kasih telah mendukung produk UMKM sirkular Gebog!',
      );
    }
  }

  bool enrollCourse({
    required String courseId,
    required String courseTitle,
    required bool usePoints,
    required int pointCost,
    required int rupiahCost,
  }) {
    if (usePoints) {
      if (ecoPoints.value < pointCost) return false;
      ecoPoints.value -= pointCost;
      enrolledCourseIds.add(courseId);
      transactions.insert(
        0,
        WalletTransactionItem(
          id: 'crs_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Daftar Kursus: $courseTitle',
          dateText: 'Baru saja',
          statusText: 'Terdaftar',
          amountDelta: 0,
          secondaryRightText: '-$pointCost Poin Eco',
          type: WalletTransactionType.course,
        ),
      );
      addNotification(
        'Terdaftar di Kursus',
        'Akses ruang belajar & sertifikat untuk "$courseTitle" telah aktif.',
      );
      return true;
    } else {
      if (balance.value < rupiahCost) return false;
      balance.value -= rupiahCost;
      enrolledCourseIds.add(courseId);
      transactions.insert(
        0,
        WalletTransactionItem(
          id: 'crs_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Daftar Kursus: $courseTitle',
          dateText: 'Baru saja',
          statusText: 'Terdaftar',
          amountDelta: -rupiahCost,
          secondaryRightText: 'Sertifikat DLH',
          type: WalletTransactionType.course,
        ),
      );
      addNotification(
        'Terdaftar di Kursus',
        'Akses ruang belajar & sertifikat untuk "$courseTitle" telah aktif.',
      );
      return true;
    }
  }

  bool unlockVideoWithPoints(String videoId, int pointCost, String title) {
    if (unlockedVideoIds.contains(videoId)) return true;
    if (ecoPoints.value < pointCost) return false;
    ecoPoints.value -= pointCost;
    unlockedVideoIds.add(videoId);
    addNotification('Modul Video Terbuka', 'Modul "$title" siap ditonton.');
    return true;
  }

  void toggleCourseBookmark(String courseId) {
    if (bookmarkedCourseIds.contains(courseId)) {
      bookmarkedCourseIds.remove(courseId);
    } else {
      bookmarkedCourseIds.add(courseId);
    }
  }

  void toggleCourseModule(String courseId, int moduleIndex) {
    final current = Set<int>.from(completedModulesByCourse[courseId] ?? {});
    if (current.contains(moduleIndex)) {
      current.remove(moduleIndex);
    } else {
      current.add(moduleIndex);
    }
    completedModulesByCourse[courseId] = current;
  }

  Set<int> getCompletedModules(String courseId) {
    return completedModulesByCourse[courseId] ?? <int>{};
  }

  String formatRupiah(num amount) {
    final isNeg = amount < 0;
    final str = amount.abs().round().toString();
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final formatted = str.replaceAllMapped(reg, (Match m) => '${m[1]}.');
    return '${isNeg ? '-' : ''}Rp $formatted';
  }
}

  WalletController getOrPutWalletController() {
    return Get.isRegistered<WalletController>()
        ? Get.find<WalletController>()
        : Get.put(WalletController(), permanent: true);
  }
