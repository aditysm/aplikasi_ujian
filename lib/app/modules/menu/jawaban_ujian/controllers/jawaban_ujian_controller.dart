// jawaban_ujian_controller.dart
import 'package:get/get.dart';

class JawabanUjianController extends GetxController {
  final soalList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyJawaban();
  }

  void _loadDummyJawaban() {
    soalList.assignAll([
      {
        "tipe": "Pilihan Ganda",
        "pertanyaan": "Siapa penemu lampu pijar?",
        "opsi": ["Thomas Edison", "Nikola Tesla", "Albert Einstein"],
        "jawaban": "Thomas Edison",
        "jawaban_siswa": "Nikola Tesla",
        "benar": false,
      },
      {
        "tipe": "Pilihan Ganda",
        "pertanyaan": "Ibukota Indonesia adalah ...",
        "opsi": ["Jawa Barat", "Jakarta", "Nusa Tenggara Barat"],
        "jawaban": "Jakarta",
        "jawaban_siswa": "Jakarta",
        "benar": true,
      },
      {
        "tipe": "Benar/Salah",
        "pertanyaan": "Bumi itu datar.",
        "opsi": ["Benar", "Salah"],
        "jawaban": "Salah",
        "jawaban_siswa": "Benar",
        "benar": false,
      },
    ]);
  }

  void toggleBenar(int index) {
    soalList[index]["benar"] = !(soalList[index]["benar"] ?? false);
    soalList.refresh();
  }
}
