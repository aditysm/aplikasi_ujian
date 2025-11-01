import 'package:flutter/material.dart';

class JawabanUjianExpansionTile extends StatelessWidget {
  final int index;
  final Map<String, dynamic> soal;
  final VoidCallback? onEdit;

  const JawabanUjianExpansionTile({
    super.key,
    required this.index,
    required this.soal,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final jawabanBenar = soal['jawaban'];
    final jawabanSiswa = soal['jawaban_siswa'];
    final benar = soal['benar'] ?? false;

    final opsi = (soal['opsi'] is List) ? soal['opsi'] : [];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Material(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(12),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            backgroundColor: benar ? Colors.green[400] : Colors.red[400],
            child: Icon(
              benar ? Icons.check : Icons.close,
              color: Colors.white,
            ),
          ),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${index + 1}. ",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Expanded(
                child: Text(
                  soal["pertanyaan"] ?? "",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          subtitle: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Tipe: ${soal['tipe'] ?? '-'}",
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
              SizedBox(
                width: 3,
              ),
              Text(" | ",
                  style: TextStyle(
                    fontSize: 12,
                  )),
              SizedBox(
                width: 3,
              ),
              Text(
                "Bobot: ${soal['bobot'] ?? 1}",
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (opsi.isNotEmpty)
                    ...List.generate(opsi.length, (i) {
                      final pilihan = opsi[i].toString();
                      final isJawabanBenar = pilihan == jawabanBenar;
                      final isJawabanSiswa = pilihan == jawabanSiswa;

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isJawabanBenar
                                ? Colors.green
                                : Colors.transparent,
                            width: isJawabanBenar ? 1.5 : 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: isJawabanSiswa
                              ? (benar
                                  ? Colors.green.withOpacity(0.12)
                                  : Colors.red.withOpacity(0.12))
                              : Colors.transparent,
                        ),
                        child: Row(
                          children: [
                            Text(
                              "${String.fromCharCode(65 + i)}.",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                pilihan,
                                style: TextStyle(
                                  fontWeight: isJawabanBenar
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color:
                                      isJawabanBenar ? Colors.green[800] : null,
                                ),
                              ),
                            ),
                            if (isJawabanSiswa)
                              Icon(
                                benar ? Icons.check_circle : Icons.cancel,
                                size: 18,
                                color: benar ? Colors.green : Colors.red,
                              )
                          ],
                        ),
                      );
                    }),
                  if (opsi.isEmpty) ...[
                    Text(
                      "Jawaban Siswa: $jawabanSiswa",
                      style: TextStyle(
                        color: benar ? Colors.green[800] : Colors.red[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.check, color: Colors.green, size: 18),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "Jawaban Benar: $jawabanBenar",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.green[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (soal["tipe"] == "esai" || soal["tipe"] == "isian")
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: onEdit,
                          icon: const Icon(Icons.edit),
                          label: const Text("Edit Benar/Salah"),
                        ),
                      ],
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
