import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SoalExpansionTile extends StatelessWidget {
  final int index;
  final Map<String, dynamic> soal;
  final bool isExpanded;
  final ValueChanged<bool>? onExpansionChanged;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const SoalExpansionTile({
    super.key,
    required this.index,
    required this.soal,
    this.isExpanded = false,
    this.onExpansionChanged,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final rawOpsi = soal['opsi'];
    List opsi = [];
    if (rawOpsi is String) {
      try {
        opsi = jsonDecode(rawOpsi) as List;
      } catch (_) {
        opsi = [];
      }
    } else if (rawOpsi is List) {
      opsi = rawOpsi;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Material(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(12),
        child: ExpansionTile(
          key: Key('soal_$index'),
          initiallyExpanded: isExpanded,
          onExpansionChanged: onExpansionChanged,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: Text(
              "${index + 1}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          title: Text(
            soal['pertanyaan'] ?? "Pertanyaan kosong",
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          subtitle: Text(
            "Tipe: ${soal['tipe'].toString().split("_").join(" ").capitalizeFirst ?? ""}, Bobot: ${soal['bobot'] ?? '-'}",
            style: const TextStyle(fontSize: 13),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (opsi.isNotEmpty)
                    Column(
                      children: opsi.asMap().entries.map((opt) {
                        final i = opt.key;
                        String text;

                        if (soal['tipe'] == "matching" &&
                            opt.value is Map<String, dynamic>) {
                          text =
                              "${opt.value['negara']} → ${opt.value['jawaban']}";
                        } else {
                          text = opt.value.toString();
                        }

                        final jawaban = soal['jawaban'];
                        final isCorrect = jawaban is List
                            ? jawaban.contains(i)
                            : jawaban.toString() == text ||
                                (soal['tipe'] == 'pilihan_ganda' &&
                                    jawaban.toString() == i.toString()) ||
                                (soal['tipe'] == 'true_false' &&
                                    jawaban.toString().toLowerCase() ==
                                        text.toLowerCase());

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: isCorrect
                                ? Colors.green.withOpacity(0.15)
                                : Colors.grey.withOpacity(0.08),
                          ),
                          child: Row(
                            children: [
                              if (soal['tipe'] == 'pilihan_ganda' ||
                                  soal['tipe'] == 'true_false')
                                Text(
                                  "${String.fromCharCode(65 + i)}.",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isCorrect ? Colors.green[800] : null,
                                  ),
                                ),
                              if (soal['tipe'] == 'pilihan_ganda' ||
                                  soal['tipe'] == 'true_false')
                                const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    fontWeight:
                                        isCorrect ? FontWeight.bold : null,
                                    color: isCorrect ? Colors.green[800] : null,
                                  ),
                                ),
                              ),
                              if (isCorrect)
                                const Icon(Icons.check_circle,
                                    color: Colors.green, size: 18),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  if (opsi.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Jawaban: ${soal['jawaban'] ?? '-'}",
                        style: const TextStyle(color: Colors.green),
                      ),
                    ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: "Edit soal",
                        icon: Icon(Icons.edit,
                            color: Theme.of(context).colorScheme.primary),
                        onPressed: onEdit,
                      ),
                      IconButton(
                        tooltip: "Hapus soal",
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: onDelete,
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
