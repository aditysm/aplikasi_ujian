import 'package:aplikasi_ujian/app/data/model/mata_pelajaran_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataMapelController extends GetxController {
  static var isLoading = false.obs;
  static var isLoadingFirst = false.obs;

  // Text editing controller untuk nama mapel
  final TextEditingController namaMapelC = TextEditingController();

  // Error message
  final RxString namaMapelError = "".obs;

  // Checkbox aktif/tidak
  final RxBool isAktif = true.obs;

  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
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

  // Dummy data mapel
  final dataMapel = [
    {"id": 1, "nama_mapel": "Matematika", "aktif": true},
    {"id": 2, "nama_mapel": "Fisika", "aktif": true},
    {"id": 3, "nama_mapel": "Kimia", "aktif": false},
    {"id": 4, "nama_mapel": "Bahasa Inggris", "aktif": true},
    {"id": 5, "nama_mapel": "Sejarah", "aktif": false},
  ].obs;

  static final RxList<MataPelajaranModel> listMapel =
      <MataPelajaranModel>[].obs;
  static final RxList<MataPelajaranModel> listAllMapel =
      <MataPelajaranModel>[].obs;
  static final RxList<MataPelajaranModel> filteredMapel =
      <MataPelajaranModel>[].obs;

  // Tambah / update mapel
  void submit() {
    if (namaMapelC.text.isEmpty) {
      namaMapelError.value = "Nama mapel wajib diisi";
      return;
    }
    namaMapelError.value = "";

    final newMapel = {
      "id": dataMapel.length + 1,
      "nama_mapel": namaMapelC.text,
      "aktif": isAktif.value,
    };

    dataMapel.add(newMapel);
    clearForm();
    Get.snackbar("Berhasil", "Mapel berhasil disimpan",
        snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onInit() {
    listAllMapel.value =
        dataMapel.map((e) => MataPelajaranModel.fromJson(e)).toList();
    super.onInit();
  }

  // Hapus mapel
  void deleteMapel(int id) {
    dataMapel.removeWhere((e) => e["id"] == id);
  }

  // Reset form
  void clearForm() {
    namaMapelC.clear();
    isAktif.value = true;
  }
}
