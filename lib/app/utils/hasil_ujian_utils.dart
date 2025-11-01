import 'package:flutter/material.dart';

class HasilExpansionTile extends StatelessWidget {
  final String namaKelas;
  final List<Map<String, dynamic>> siswaList;
  final void Function()? onTapSiswa;

  const HasilExpansionTile({
    super.key,
    required this.namaKelas,
    required this.siswaList,
    this.onTapSiswa,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Material(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(12),
        child: ExpansionTile(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          title: Text(
            namaKelas,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          leading: Icon(Icons.school),
          children: [
            if (siswaList.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text("Belum ada data siswa"),
              )
            else
              ...siswaList.asMap().entries.map((entry) {
                final i = entry.key;
                final siswa = entry.value;

                return ListTile(
                  onTap: onTapSiswa,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading: Text(
                    "${i + 1}.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  title: Text(siswa['nama'] ?? 'Tanpa nama'),
                  subtitle: Text("Nilai: ${siswa['nilai'] ?? '-'}"),
                );
              }),
          ],
        ),
      ),
    );
  }
}
