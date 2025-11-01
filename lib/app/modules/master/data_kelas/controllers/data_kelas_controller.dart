import 'package:aplikasi_ujian/app/data/model/kelas_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataKelasController extends GetxController {
  final kelasC = TextEditingController();

  // Reactive variables untuk dropdown dan error
  var kelas = ''.obs;
  var kelasError = ''.obs;

  // Loading state
  static var isLoading = false.obs;

  // List Kelas (bisa ambil dari API atau database)
  var kelasList = <String>[].obs;

  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
  final selectedIndex = (-1).obs;
  static var currentPage = 1.obs;
  static var recordCount = 4.obs;
  static var pageCount = 1.obs;
  RxInt filterIdKlub = RxInt(0);

  // Error messages
  final RxString tahunAjaranError = ''.obs;

  // Dropdown tahun ajaran
  final RxString tahunAjaran = ''.obs;
  final List<String> tahunAjaranList = [
    "2023/2024",
    "2024/2025",
    "2025/2026",
  ];
  var hasChanged = false.obs;
  static final isLoadingFirst = false.obs;

  static final RxList<KelasModel> listKelas = <KelasModel>[].obs;
  static final RxList<KelasModel> listAllKelas = <KelasModel>[].obs;
  static final RxList<KelasModel> filteredKelas = <KelasModel>[].obs;

  final dataKelas = [
    {
      'nama_kelas': 'XI',
      'nama_jurusan': "Rekayasa Perangkat Lunak",
      'id_tahun': 21,
    },
    {
      'nama_kelas': 'XII',
      'nama_jurusan': 'Bisnis Digital',
      'id_tahun': 21,
    },
    {
      'nama_jurusan': 'Bisnis Retail',
      'nama_kelas': 'XI',
      'id_tahun': 21,
    },
    {
      'nama_kelas': 'XI',
      'nama_jurusan': 'Manajemen Perkantoran',
      'id_tahun': 21,
    },
  ];

  @override
  void onInit() {
    listAllKelas.value = dataKelas.map((e) => KelasModel.fromJson(e)).toList();
    super.onInit();
  }

  // Field controllers
  final usernameC = TextEditingController();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final fullNameC = TextEditingController();
  final departmentC = TextEditingController();

  // Rx state
  var obscurePassword = true.obs;

  // Error states
  var usernameError = "".obs;
  var emailError = "".obs;
  var passwordError = "".obs;
  var fullNameError = "".obs;

  void handleChange() {
    if (usernameC.text.isNotEmpty) usernameError.value = "";
    if (emailC.text.isNotEmpty) emailError.value = "";
    if (passwordC.text.isNotEmpty) passwordError.value = "";
    if (fullNameC.text.isNotEmpty) fullNameError.value = "";
  }

  bool validate() {
    bool valid = true;

    if (usernameC.text.isEmpty) {
      usernameError.value = "Username wajib diisi";
      valid = false;
    }
    if (emailC.text.isEmpty) {
      emailError.value = "Email wajib diisi";
      valid = false;
    }
    if (passwordC.text.isEmpty) {
      passwordError.value = "Password wajib diisi";
      valid = false;
    }
    if (fullNameC.text.isEmpty) {
      fullNameError.value = "Nama lengkap wajib diisi";
      valid = false;
    }

    return valid;
  }

  Future<void> submit() async {
    if (!validate()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));

      final userData = {
        "username": usernameC.text,
        "email": emailC.text,
        "password_hash": passwordC.text,
        "full_name": fullNameC.text,
        "department": departmentC.text.isEmpty ? null : departmentC.text,
      };

      debugPrint("Data User disubmit: $userData");

      Get.snackbar("Berhasil", "Data user berhasil disimpan",
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", "Gagal menyimpan data: $e",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.7),
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
