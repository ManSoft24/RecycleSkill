import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/controllers/wallet_ctr.dart';
import 'package:recycle_skill/routes.dart';

class ProfileCtr extends GetxController {
  final WalletController wallet = getOrPutWalletController();

  RxInt currentLevel = 2.obs;
  RxInt currentPoints = 425.obs;
  RxInt maxPoints = 500.obs;

  RxInt get balance => wallet.balance;
  RxInt get ecoPoints => wallet.ecoPoints;
  RxInt get weeklyEcoPoints => wallet.weeklyEcoPoints;
  RxDouble get collectedWasteKg => wallet.collectedWasteKg;
  RxInt get savedTrees => wallet.savedTrees;

  int get nextLevel => currentLevel.value + 1;
  String get currentLevelText => 'Eco Hero Tingkat ${currentLevel.value}';

  double get co2Reduction =>
      double.parse((ecoPoints.value / 24.3).toStringAsFixed(1));

  String get formattedBalance => wallet.formatRupiah(balance.value);

  void addPoints({required int points}) {
    currentPoints.value += points;
    if (currentPoints.value >= maxPoints.value) {
      levelUp();
    }
  } 

  void levelUp() {
    currentPoints.value -= maxPoints.value;
    currentLevel.value++;
    maxPoints.value += 100;

    Get.snackbar(
      'Selamat!',
      'Anda telah naik level!',
      margin: const EdgeInsets.all(15),
      colorText: const Color.fromARGB(255, 0, 0, 0),
    );
  }

  void onMutasiTap() {
    Get.toNamed(Routes.mutasi);
  }

  void onWithdrawTap() {
    Get.toNamed(Routes.tarik_tunai);
  }

  void onRedeemTap() {
    Get.toNamed(Routes.tukar_hadiah);
  }
}

ProfileCtr getOrPutLevelController() {
  return Get.isRegistered<ProfileCtr>()
      ? Get.find<ProfileCtr>()
      : Get.put(ProfileCtr(), permanent: true);
}
