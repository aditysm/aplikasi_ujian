import 'package:get/get.dart';

import '../modules/menu/jawaban_ujian/bindings/jawaban_ujian_binding.dart';
import '../modules/menu/jawaban_ujian/views/jawaban_ujian_view.dart';
import '../modules/master/data_jurusan/bindings/data_jurusan_binding.dart';
import '../modules/master/data_jurusan/views/data_jurusan_view.dart';
import '../modules/master/data_kelas/bindings/data_kelas_binding.dart';
import '../modules/master/data_kelas/views/data_kelas_view.dart';
import '../modules/master/data_mapel/bindings/data_mapel_binding.dart';
import '../modules/master/data_mapel/views/data_mapel_view.dart';
import '../modules/master/data_operator/bindings/data_operator_binding.dart';
import '../modules/master/data_operator/views/data_operator_view.dart';
import '../modules/master/data_siswa/bindings/data_siswa_binding.dart';
import '../modules/master/data_siswa/views/data_siswa_view.dart';
import '../modules/menu/detil_ujian/bindings/detil_ujian_binding.dart';
import '../modules/menu/detil_ujian/views/detil_ujian_view.dart';
import '../modules/menu/hasil_ujian/bindings/hasil_ujian_binding.dart';
import '../modules/menu/hasil_ujian/views/hasil_ujian_view.dart';
import '../modules/menu/menu_ujian/bindings/menu_ujian_binding.dart';
import '../modules/menu/menu_ujian/views/menu_ujian_view.dart';
import '../modules/menu/ruang_ujian/bindings/ruang_ujian_binding.dart';
import '../modules/menu/ruang_ujian/views/ruang_ujian_view.dart';
import '../modules/menu/soal_ujian/bindings/soal_ujian_binding.dart';
import '../modules/menu/soal_ujian/views/soal_ujian_view.dart';
import '../modules/public/home/bindings/home_binding.dart';
import '../modules/public/home/views/home_view.dart';
import '../modules/public/login/bindings/login_binding.dart';
import '../modules/public/login/views/login_view.dart';
import '../modules/public/pengaturan/bindings/pengaturan_binding.dart';
import '../modules/public/pengaturan/views/pengaturan_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.DATA_SISWA,
      page: () => const DataSiswaView(),
      binding: DataSiswaBinding(),
    ),
    GetPage(
      name: _Paths.DATA_MAPEL,
      page: () => const DataMapelView(),
      binding: DataMapelBinding(),
    ),
    GetPage(
      name: _Paths.DATA_JURUSAN,
      page: () => const DataJurusanView(),
      binding: DataJurusanBinding(),
    ),
    GetPage(
      name: _Paths.MENU_UJIAN,
      page: () => const MenuUjianView(),
      binding: MenuUjianBinding(),
    ),
    GetPage(
      name: _Paths.RUANG_UJIAN,
      page: () => const RuangUjianView(),
      binding: RuangUjianBinding(),
    ),
    GetPage(
      name: _Paths.PENGATURAN,
      page: () => const PengaturanView(),
      binding: PengaturanBinding(),
    ),
    GetPage(
      name: _Paths.DATA_KELAS,
      page: () => const DataKelasView(),
      binding: DataKelasBinding(),
    ),
    GetPage(
      name: _Paths.DATA_OPERATOR,
      page: () => const DataOperatorView(),
      binding: DataOperatorBinding(),
    ),
    GetPage(
      name: _Paths.DETIL_UJIAN,
      page: () => const DetilUjianView(),
      binding: DetilUjianBinding(),
    ),
    GetPage(
      name: _Paths.SOAL_UJIAN,
      page: () => const SoalUjianView(),
      binding: SoalUjianBinding(),
    ),
    GetPage(
      name: _Paths.HASIL_UJIAN,
      page: () => const HasilUjianView(),
      binding: HasilUjianBinding(),
    ),
    GetPage(
      name: _Paths.JAWABAN_UJIAN,
      page: () => const JawabanUjianView(),
      binding: JawabanUjianBinding(),
    ),
  ];
}
