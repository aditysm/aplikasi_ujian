import 'package:aplikasi_ujian/app/data/model/siswa_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataSiswaController extends GetxController {
  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
  static var isLoading = false.obs;
  final selectedIndex = (-1).obs;
  static var currentPage = 1.obs;
  static var recordCount = 5.obs;
  static var pageCount = 1.obs;
  RxInt filterIdKlub = RxInt(0);
  // Form controllers
  final TextEditingController siswaC = TextEditingController();

  // Text controllers
  final TextEditingController fullNameC = TextEditingController();
  final TextEditingController nisC = TextEditingController();
  final TextEditingController passwordC = TextEditingController();

  // Obscure password
  final RxBool obscurePassword = true.obs;

  // Dropdown selected values
  final RxString selectedClass = "".obs;
  final RxString selectedJurusan = "".obs;

  // Dropdown options (dummy)
  final List<String> kelasList = [
    "X IPA 1",
    "X IPA 2",
    "XI IPA 1",
    "XI IPA 2",
    "XII IPA 1",
    "XII IPA 2",
  ];

  final List<String> jurusanList = [
    "IPA",
    "IPS",
    "Bahasa",
    "TKJ",
    "RPL",
  ];

  // Error messages
  final RxString fullNameError = "".obs;
  final RxString nisError = "".obs;
  final RxString passwordError = "".obs;
  final RxString kelasError = "".obs;
  final RxString jurusanError = "".obs;

  // Error messages
  final RxString siswaError = ''.obs;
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

  static final RxList<SiswaModel> listSiswa = <SiswaModel>[].obs;
  static final RxList<SiswaModel> listAllSiswa = <SiswaModel>[].obs;
  static final RxList<SiswaModel> filteredSiswa = <SiswaModel>[].obs;

  final dataSiswa = [
    {
      "id": 1,
      "nama_jurusan": "Teknik Komputer Jaringan",
      "nama_siswa": "Rina Salsabila",
      "id_tahun": 2025,
      "nis": 23118501,
      "nama_kelas": "XII TKJ 1",
      "id_jurusan": 101
    },
    {
      "id": 2,
      "nama_jurusan": "Rekayasa Perangkat Lunak",
      "nama_siswa": "Aditya Putra",
      "id_tahun": 2025,
      "nis": 23118502,
      "nama_kelas": "XII RPL 2",
      "id_jurusan": 102
    },
    {
      "id": 3,
      "nama_jurusan": "Multimedia",
      "nama_siswa": "Budi Santoso",
      "id_tahun": 2025,
      "nis": 23118503,
      "nama_kelas": "XII MM 1",
      "id_jurusan": 103
    },
    {
      "id": 4,
      "nama_jurusan": "Akuntansi",
      "nama_siswa": "Siti Aminah",
      "id_tahun": 2025,
      "nis": 23118504,
      "nama_kelas": "XII AK 1",
      "id_jurusan": 104
    },
    {
      "id": 5,
      "nama_jurusan": "Otomatisasi Tata Kelola Perkantoran",
      "nama_siswa": "Andi Wijaya",
      "id_tahun": 2025,
      "nis": 23118505,
      "nama_kelas": "XII OTKP 1",
      "id_jurusan": 105
    }
  ];

  @override
  void onInit() {
    listAllSiswa.value = dataSiswa.map((e) => SiswaModel.fromJson(e)).toList();
    super.onInit();
  }

  // Field controllers
  final usernameC = TextEditingController();
  final emailC = TextEditingController();
  final departmentC = TextEditingController();
  // Error states
  var usernameError = "".obs;
  var emailError = "".obs;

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
