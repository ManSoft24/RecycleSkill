import 'package:recycle_skill/pages/login_admin_pages.dart';
import 'package:recycle_skill/pages/login_siswa_pages.dart';
import 'package:recycle_skill/pages/main_menu_pages.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get.dart';
import 'package:recycle_skill/pages/detail_kursus_page.dart';
import 'package:recycle_skill/pages/konfirmasi_penukaran_page.dart';
import 'package:recycle_skill/pages/konfirmasi_timbangan_page.dart';
import 'package:recycle_skill/pages/kursus_page.dart';
import 'package:recycle_skill/pages/lacak_penjemputan_page.dart';
import 'package:recycle_skill/pages/peta_penjemputan_page.dart';
import 'package:recycle_skill/pages/riwayat_transaksi_page.dart';
import 'package:recycle_skill/pages/ruang_belajar_page.dart';
import 'package:recycle_skill/pages/tiket_penyerahan_page.dart';
import 'package:recycle_skill/pages/tiket_pickup_page.dart';
import 'package:recycle_skill/pages/transaksi_sukses_page.dart';
import 'package:recycle_skill/pages/tukar_sampah_page.dart';
import 'package:recycle_skill/pages/wallets/mutasi_pages.dart';
import 'package:recycle_skill/pages/wallets/tarik_tunai_pages.dart';
import 'package:recycle_skill/pages/wallets/tukar_hadiah_pages.dart';

class Routes {
  static const String transaksi_sukses = "/transaksi_sukses";
  static const String konfirmasi_timbangan = "/konfirmasi_timbangan";
  static const String lacak_penjemputan = "/lacak_penjemputan";
  static const String tiket_penyerahan = "/tiket_penyerahan";
  static const String konfirmasi_penukaran = "/konfirmasi_penukaran";
  static const String tiket_pickup = "/tiket_pickup";
  static const String tukar_sampah = "/tukar_sampah";
  static const String main_menu = "/main_menu_pages";
  static const String tukar_hadiah = "/tukar_hadiah_pages";
  static const String tarik_tunai = "/tarik_tunai_pages";
  static const String mutasi = "/mutasi_pages";

  static const String peta = "/peta";
  static const String ruang_belajar = "/ruang_belajar";
  static const String detail_kursus = "/detail_kursus";
  static const String kursus = "/kursus";
  static const String riwayat_transaksi = "/riwayat_transaksi";

  static const String login_siswa = "/login_siswa_pages";
  static const String login_admin = "/login_admin_pages";

  static final pages = [
    GetPage(name: transaksi_sukses, page: () => const TransaksiSuksesPage()),
    GetPage(
      name: konfirmasi_timbangan,
      page: () => const KonfirmasiTimbanganPage(),
    ),
    GetPage(name: lacak_penjemputan, page: () => const LacakPenjemputanPage()),
    GetPage(name: tiket_penyerahan, page: () => const TiketPenyerahanPage()),
    GetPage(
      name: konfirmasi_penukaran,
      page: () => const KonfirmasiPenukaranPage(),
    ),
    GetPage(name: tiket_pickup, page: () => const TiketPickupPage()),
    GetPage(name: tukar_sampah, page: () => const TukarSampahPage()),
    GetPage(name: main_menu, page: () => MainManuPages()),
    GetPage(name: tukar_hadiah, page: () => TukarHadiahPages()),
    GetPage(name: tarik_tunai, page: () => TarikTunaiPages()),
    GetPage(name: mutasi, page: () => MutasiPages()),

    GetPage(
      name: peta,
      page: () => const PetaPenjemputanPage(isEmbedded: false),
    ),
    GetPage(name: ruang_belajar, page: () => const RuangBelajarPage()),
    GetPage(name: detail_kursus, page: () => const DetailKursusPage()),
    GetPage(name: kursus, page: () => const KursusPage()),
    GetPage(name: riwayat_transaksi, page: () => const RiwayatTransaksiPage()),

    GetPage(name: login_siswa, page: () => LoginSiswaPages()),
    GetPage(name: login_admin, page: () => LoginAdminPages()),
  ];
}
