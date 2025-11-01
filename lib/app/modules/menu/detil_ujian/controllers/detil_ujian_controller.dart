import 'package:aplikasi_ujian/app/data/model/jadwal_ujian_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetilUjianController extends GetxController {
  static final dataUjian = Rx<JadwalUjianModel?>(null);

  var soalList = <Map<String, dynamic>>[].obs;
  var editIndex = Rxn<int>();

  // Form controllers (sudah ada dari kode Anda)
  final tipeSoal = "".obs;
  final pertanyaanC = TextEditingController();
  final mediaC = TextEditingController();
  final opsiC = TextEditingController();
  final jawabanBenarC = TextEditingController();
  final bobotC = TextEditingController(text: "1");

  final pertanyaanError = "".obs;
  final tipeError = "".obs;

  void resetForm() {
    editIndex.value = null;
    tipeSoal.value = "";
    pertanyaanC.clear();
    mediaC.clear();
    opsiC.clear();
    jawabanBenarC.clear();
    bobotC.text = "1";
  }

  void loadDummyData() {
    soalList.assignAll([
      {
        "pertanyaan": "Siapa penemu lampu pijar?",
        "tipe": "pilihan_ganda",
        "bobot": 2,
        "opsi": ["Thomas Edison", "Nikola Tesla", "Albert Einstein"],
        "jawaban": "0",
      },
      {
        "pertanyaan": "Jelaskan proses fotosintesis!",
        "tipe": "esai",
        "bobot": 3,
        "opsi": [],
        "jawaban":
            "Fotosintesis adalah proses tumbuhan hijau membuat makanan dengan bantuan cahaya matahari.",
      },
      {
        "pertanyaan": "Ibukota Indonesia adalah ...",
        "tipe": "esai",
        "bobot": 1,
        "opsi": [],
        "jawaban": "Jakarta",
      },
      {
        "pertanyaan": "Bumi itu datar.",
        "tipe": "true_false",
        "bobot": 1,
        "opsi": ["Benar", "Salah"],
        "jawaban": "Benar",
      },
      {
        "pertanyaan": "Cocokkan negara dengan ibukotanya!",
        "tipe": "matching",
        "bobot": 2,
        "opsi": [
          {"negara": "Jepang", "jawaban": "Tokyo"},
          {"negara": "Prancis", "jawaban": "Paris"},
          {"negara": "Mesir", "jawaban": "Kairo"},
        ],
        "jawaban": "Semua pasangan benar",
      },
      {
        "pertanyaan": "Identifikasi benda pada gambar berikut.",
        "tipe": "gambar",
        "bobot": 2,
        "opsi": ["Kecapi", "Drum", "Gitar"],
        "jawaban": "Gitar",
        "media": "assets/images/gitar.png",
      },
      {
        "pertanyaan": "Dengarkan audio berikut dan sebutkan judul lagunya.",
        "tipe": "audio",
        "bobot": 2,
        "opsi": ["Indonesia Raya", "Mangu", "Backburner"],
        "jawaban": "Indonesia Raya",
        "media": "assets/audio/indonesia_raya.mp3",
      },
    ]);
  }

  void handleChange() {}
}
