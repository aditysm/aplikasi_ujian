import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:aplikasi_ujian/app/utils/soal_ujian_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/soal_ujian_controller.dart';

class SoalUjianView extends GetView<SoalUjianController> {
  const SoalUjianView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SoalUjianController());
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            title: Text('Manajemen Soal'),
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
              isDesktop
                  ? ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text("Tambah Soal"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      onPressed: () {
                        controller.resetForm();
                        controller.openFormDialog();
                      },
                    )
                  : IconButton(
                      tooltip: "Tambah Soal",
                      onPressed: () {
                        controller.resetForm();
                        controller.openFormDialog();
                      },
                      icon: const Icon(Icons.add),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                      ),
                    ),
            ],
          ),
        ),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: padding, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (controller.soalList.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Text(
                      "Belum ada soal, silakan tambahkan.",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                )
              else
                ...controller.soalList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final soal = entry.value;

                  return SoalExpansionTile(
                    index: index,
                    soal: soal,
                    onEdit: () {
                      controller.loadSoalToForm(soal, index);
                      controller.openFormDialog();
                    },
                    onDelete: () => controller.hapusSoal(index),
                  );
                }),
            ],
          ),
        );
      }),
    );
  }
}
