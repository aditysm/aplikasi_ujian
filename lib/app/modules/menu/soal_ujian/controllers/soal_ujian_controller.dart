import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SoalUjianController extends GetxController {
  final soalList = <Map<String, dynamic>>[].obs;

  final pertanyaanC = TextEditingController();
  final bobotC = TextEditingController();
  final opsiC = TextEditingController();
  final jawabanC = TextEditingController();
  final tipe = "pilihan_ganda".obs;

  var countFilter = 0.obs;
  var isFilter = false.obs;

  int? editingIndex;

  @override
  void onInit() {
    super.onInit();
    _loadDummyData(); // panggil dummy saat init
  }

  void _loadDummyData() {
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

  void resetForm() {
    pertanyaanC.clear();
    bobotC.clear();
    opsiC.clear();
    jawabanC.clear();
    tipe.value = "pilihan_ganda";
    editingIndex = null;
  }

  void loadSoalToForm(Map<String, dynamic> soal, int index) {
    pertanyaanC.text = soal['pertanyaan'] ?? '';
    bobotC.text = soal['bobot']?.toString() ?? '';
    opsiC.text = soal['opsi'] is List
        ? jsonEncode(soal['opsi'])
        : (soal['opsi']?.toString() ?? '');
    jawabanC.text = soal['jawaban']?.toString() ?? '';
    tipe.value = soal['tipe'] ?? "pilihan_ganda";
    editingIndex = index;
  }

  void simpanSoal() {
    final soal = {
      "pertanyaan": pertanyaanC.text,
      "tipe": tipe.value,
      "bobot": int.tryParse(bobotC.text) ?? 1,
      "opsi": _parseOpsi(opsiC.text),
      "jawaban": jawabanC.text,
    };

    if (editingIndex != null) {
      soalList[editingIndex!] = soal;
    } else {
      soalList.add(soal);
    }
    Get.back();
  }

  void hapusSoal(int index) {
    soalList.removeAt(index);
  }

  void openFormDialog() {
    final theme = Get.context!.theme;

    InputDecoration inputDecoration(String hint) {
      return InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: theme.cardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
        hintStyle: const TextStyle(fontWeight: FontWeight.normal),
      );
    }

    Widget inputField(Widget child,
        {required String label, bool isImportant = false}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500)),
              const SizedBox(width: 4),
              if (isImportant)
                Text("*",
                    style:
                        theme.textTheme.bodyLarge?.copyWith(color: Colors.red)),
            ],
          ),
          const SizedBox(height: 5),
          child,
        ],
      );
    }

    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          constraints: BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(25),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  editingIndex == null ? "Tambah Soal" : "Edit Soal",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    // Tipe Soal
                    inputField(
                      Obx(() => DropdownButtonFormField<String>(
                            value: tipe.value,
                            decoration: inputDecoration("Pilih tipe soal"),
                            items: const [
                              DropdownMenuItem(
                                  value: "pilihan_ganda",
                                  child: Text("Pilihan Ganda")),
                              DropdownMenuItem(
                                  value: "esai", child: Text("Esai")),
                              DropdownMenuItem(
                                  value: "isian", child: Text("Isian")),
                              DropdownMenuItem(
                                  value: "true_false",
                                  child: Text("Benar/Salah")),
                              DropdownMenuItem(
                                  value: "matching", child: Text("Matching")),
                              DropdownMenuItem(
                                  value: "gambar", child: Text("Gambar")),
                              DropdownMenuItem(
                                  value: "audio", child: Text("Audio")),
                            ],
                            onChanged: (val) {
                              if (val != null) tipe.value = val;
                            },
                          )),
                      label: "Tipe Soal",
                      isImportant: true,
                    ),

                    // Pertanyaan
                    inputField(
                      TextField(
                        controller: pertanyaanC,
                        maxLines: 3,
                        decoration: inputDecoration("Masukkan pertanyaan"),
                      ),
                      label: "Pertanyaan",
                      isImportant: true,
                    ),

                    // Bobot
                    inputField(
                      TextField(
                        controller: bobotC,
                        keyboardType: TextInputType.number,
                        decoration: inputDecoration("Masukkan bobot soal"),
                      ),
                      label: "Bobot",
                    ),

                    // Opsi & Jawaban
                    Obx(() {
                      if (tipe.value == "pilihan_ganda" ||
                          tipe.value == "true_false" ||
                          tipe.value == "matching" ||
                          tipe.value == "gambar" ||
                          tipe.value == "audio") {
                        return inputField(
                          Column(
                            children: [
                              TextField(
                                controller: opsiC,
                                maxLines: 2,
                                decoration: inputDecoration(
                                    "Masukkan opsi (contoh: [\"A\",\"B\"] atau JSON array)"),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: jawabanC,
                                maxLines: 2,
                                decoration:
                                    inputDecoration("Masukkan jawaban benar"),
                              ),
                            ],
                          ),
                          label: "Opsi & Jawaban",
                        );
                      } else {
                        return inputField(
                          TextField(
                            controller: jawabanC,
                            decoration: inputDecoration("Masukkan jawaban"),
                          ),
                          label: "Jawaban",
                        );
                      }
                    }),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text("Batal"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: simpanSoal,
                      child: const Text("Simpan"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  List _parseOpsi(String text) {
    try {
      final parsed = jsonDecode(text);
      if (parsed is List) return parsed;
    } catch (_) {}
    return [];
  }
}
