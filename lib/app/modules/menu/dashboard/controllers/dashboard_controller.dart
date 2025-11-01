import 'package:aplikasi_ujian/app/data/model/jadwal_ujian_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  static final scrollController = ScrollController();
  static final RxList<JadwalUjianModel> listAllUjian = <JadwalUjianModel>[].obs;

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
  ];

  @override
  void onInit() {
    listAllUjian.value =
        dataUjian.map((e) => JadwalUjianModel.fromJson(e)).toList();
    super.onInit();
  }
}
