// ignore: file_names
import 'package:aplikasi_ujian/app/data/model/jadwal_ujian_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuUjianController extends GetxController {
  /// Tab aktif
  var currentTab = 'Semua'.obs;

  /// Data semua jadwal ujian
  static final RxList<JadwalUjianModel> listAllUjian = <JadwalUjianModel>[].obs;

  /// Filter dan state
  var filterKelas = Rx<String?>(null);
  var countFilter = 0.obs;
  var isFilter = false.obs;
  var isSearch = false.obs;
  static var isLoadingFirst = false.obs;
  static var isLoading = false.obs;

  /// Search
  final RxString searchQuery = ''.obs;
  var isSearchVisible = false.obs;
  final searchFocusNode = FocusNode();
  final searchController = TextEditingController();

  /// Data dummy jadwal ujian
  final dataUjian = [
    {
      "id": 1,
      "kelas": "Kelas XII",
      "label": "UTS",
      "mapel": "Matematika",
      "description": "Dilaksanakan secara online pada 10 Oktober 2025.",
      "peserta": "200",
      "date": "10 Oktober 2025",
      "time": "Pukul 08:00",
    },
    {
      "id": 2,
      "kelas": "Kelas XI",
      "label": "UAS",
      "mapel": "Fisika",
      "description": "Ujian akhir semester untuk kelas XI.",
      "peserta": "180",
      "date": "20 Oktober 2025",
      "time": "Pukul 09:00",
    },
    {
      "id": 3,
      "kelas": "Kelas X",
      "label": "ANBK",
      "mapel": "Literasi",
      "description":
          "Dilaksanakan di laboratorium komputer pada 15 Oktober 2025.",
      "peserta": "150",
      "date": "15 Oktober 2025",
      "time": "Pukul 07:30",
    },
    {
      "id": 4,
      "kelas": "Kelas XII",
      "label": "TKA",
      "mapel": "Bahasa Inggris",
      "description":
          "Tes kompetensi akademik untuk persiapan masuk perguruan tinggi.",
      "peserta": "120",
      "date": "25 Januari 2025",
      "time": "Pukul 08:00",
    },
    {
      "id": 5,
      "kelas": "Kelas X",
      "label": "UTS",
      "mapel": "Bahasa Indonesia",
      "description": "Ujian tengah semester Bahasa Indonesia.",
      "peserta": "160",
      "date": "12 Oktober 2025",
      "time": "Pukul 08:30",
    },
    {
      "id": 6,
      "kelas": "Kelas XI",
      "label": "UAS",
      "mapel": "Kimia",
      "description": "Ujian akhir semester Kimia.",
      "peserta": "170",
      "date": "22 Oktober 2025",
      "time": "Pukul 10:00",
    },
    {
      "id": 7,
      "kelas": "Kelas XII",
      "label": "UTS",
      "mapel": "Ekonomi",
      "description": "Ujian tengah semester Ekonomi kelas XII.",
      "peserta": "190",
      "date": "14 Oktober 2025",
      "time": "Pukul 09:30",
    },
    {
      "id": 8,
      "kelas": "Kelas XI",
      "label": "Try Out",
      "mapel": "Matematika",
      "description": "Simulasi ujian masuk perguruan tinggi.",
      "peserta": "140",
      "date": "28 Oktober 2025",
      "time": "Pukul 07:45",
    },
    {
      "id": 9,
      "kelas": "Kelas X",
      "label": "UAS",
      "mapel": "Sejarah",
      "description": "Ujian akhir semester Sejarah.",
      "peserta": "155 peserta",
      "date": "30 Oktober 2025",
      "time": "Pukul 08:15",
    },
    {
      "id": 10,
      "kelas": "Kelas XII",
      "label": "TKA",
      "description": "Tes kompetensi akademik bidang Matematika.",
      "peserta": "125 peserta",
      "date": "05 November 2025",
      "time": "Pukul 08:00",
    },
    {
      "id": 11,
      "kelas": "Kelas XI",
      "label": "UTS",
      "mapel": "Biologi",
      "description": "Ujian tengah semester Biologi kelas XI.",
      "peserta": "175 peserta",
      "date": "18 Oktober 2025",
      "time": "Pukul 09:00",
    },
    {
      "id": 12,
      "kelas": "Kelas X",
      "label": "Praktek",
      "mapel": "Informatika",
      "description": "Ujian praktek menggunakan aplikasi pengolah data.",
      "peserta": "130 peserta",
      "date": "02 November 2025",
      "time": "Pukul 10:30",
    },
  ];

  List<JadwalUjianModel> get filteredUjianPage {
    return listAllUjian.where((e) {
      final now = DateTime.now();

      final tanggal = DateTime.tryParse(
        "${e.date} ${e.time}".replaceAll("Pukul ", ""),
      );

      if (currentTab.value == 'Semua') {
        return true;
      } else if (currentTab.value == 'Sedang Berlangsung') {
        if (tanggal != null) {
          final selesai = tanggal.add(const Duration(hours: 2));
          return now.isAfter(tanggal) && now.isBefore(selesai);
        }
      } else if (currentTab.value == 'Akan Datang') {
        if (tanggal != null) {
          return tanggal.isAfter(now);
        }
      } else if (currentTab.value == 'Selesai') {
        if (tanggal != null) {
          final selesai = tanggal.add(const Duration(hours: 2));
          return selesai.isBefore(now);
        }
      }
      return false;
    }).toList();
  }

  @override
  void onInit() {
    listAllUjian.value =
        dataUjian.map((e) => JadwalUjianModel.fromJson(e)).toList();
    super.onInit();
  }

  /// Reset filter
  void resetFilter() {
    filterKelas.value = null;
    countFilter.value = 0;
  }

  /// Fungsi search
  List<JadwalUjianModel> get searchedUjian {
    if (searchQuery.isEmpty) return filteredUjianPage;
    return filteredUjianPage
        .where((e) =>
            e.label!.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            e.kelas!.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
