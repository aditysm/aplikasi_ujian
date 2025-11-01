import 'package:aplikasi_ujian/app/utils/jawaban_ujian_utils.dart';
import 'package:aplikasi_ujian/app/utils/statistik_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/jawaban_ujian_controller.dart';

class JawabanUjianView extends GetView<JawabanUjianController> {
  const JawabanUjianView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(JawabanUjianController());
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            title: const Text('Jawaban Andi - X RPL 1'),
            centerTitle: true,
            leading: IconButton(
              tooltip: "Kembali",
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
            ),
            elevation: 2,
          ),
        ),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: padding, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(builder: (context, constraints) {
                final isDesktop = constraints.maxWidth > 900;
                final cardWidth = isDesktop
                    ? (constraints.maxWidth - 48) / 4
                    : (constraints.maxWidth - 24) / 2;
                return Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        title: "Nilai Siswa",
                        value: "86.2",
                        icon: Icons.grade,
                        width: cardWidth,
                        index: 0,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        title: "Jawaban Benar",
                        value: "1",
                        icon: Icons.check_circle,
                        width: cardWidth,
                        index: 1,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        title: "Jawaban Salah",
                        value: "2",
                        icon: Icons.cancel,
                        width: cardWidth,
                        index: 2,
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 20),
              if (controller.soalList.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Text(
                      "Belum ada jawaban siswa.",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                )
              else
                ...controller.soalList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final soal = entry.value;

                  return JawabanUjianExpansionTile(
                    index: index,
                    soal: soal,
                    onEdit: () => controller.toggleBenar(index),
                  );
                }),
            ],
          ),
        );
      }),
    );
  }
}
