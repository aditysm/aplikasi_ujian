import 'package:aplikasi_ujian/app/modules/menu/jawaban_ujian/views/jawaban_ujian_view.dart';
import 'package:aplikasi_ujian/app/modules/menu/soal_ujian/views/soal_ujian_view.dart';
import 'package:aplikasi_ujian/app/utils/exam_badge.dart';
import 'package:aplikasi_ujian/app/utils/hasil_ujian_utils.dart';
import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/hasil_ujian_controller.dart';

class HasilUjianView extends GetView<HasilUjianController> {
  const HasilUjianView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HasilUjianController());
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;

    final examBadge =
        ExamBadge(examType: HasilUjianController.dataUjian.value?.label ?? "");
    final accentColor = examBadge.accentColor;
    final icon = examBadge.icon;

    final item = HasilUjianController.dataUjian.value;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            title: Text('Hasil Ujian'),
            centerTitle: true,
            leading: IconButton(
              tooltip: "Kembali",
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back),
            ),
            elevation: 2,
            actions: [
              FilterActionBar(
                isFilter: controller.isFilter,
                countFilter: controller.countFilter,
                onFilter: () {},
                onResetFilter: () {},
                isSmall: isDesktop,
              ),
              SizedBox(width: 15),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: accentColor,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black.withOpacity(0.35),
                ),
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Icon Ujian
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.white.withOpacity(0.25),
                      child: Icon(
                        icon,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 14),

                    /// Nama Sekolah
                    Text(
                      "${item?.label ?? ""} ${item?.mapel ?? ""}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      item?.description ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),

                    /// Info Chips
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _infoChip(
                            Icons.group, "${item?.peserta ?? ""} peserta"),
                        _infoChip(Icons.event_note, item?.date ?? ""),
                        _infoChip(Icons.article, "40 Soal"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.kelasList.isEmpty) {
                  return const Center(
                      child: Text("Belum ada data hasil ujian"));
                }

                return ListView(
                  // padding: const EdgeInsets.all(16),
                  children: controller.kelasList.asMap().entries.map((entry) {
                    final index = entry.key;
                    final kelas = entry.value;

                    return HasilExpansionTile(
                      namaKelas: kelas['namaKelas'] ?? "Kelas ${index + 1}",
                      siswaList:
                          (kelas['siswa'] as List).cast<Map<String, dynamic>>(),
                      onTapSiswa: () => Get.to(() => JawabanUjianView()),
                    );
                  }).toList(),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
