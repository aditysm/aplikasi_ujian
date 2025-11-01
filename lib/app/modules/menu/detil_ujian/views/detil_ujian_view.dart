// ignore_for_file: deprecated_member_use
import 'package:aplikasi_ujian/app/modules/menu/hasil_ujian/controllers/hasil_ujian_controller.dart';
import 'package:aplikasi_ujian/app/modules/menu/hasil_ujian/views/hasil_ujian_view.dart';
import 'package:aplikasi_ujian/app/modules/menu/soal_ujian/controllers/soal_ujian_controller.dart';
import 'package:aplikasi_ujian/app/modules/menu/soal_ujian/views/soal_ujian_view.dart';
import 'package:aplikasi_ujian/app/utils/app_colors.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:aplikasi_ujian/app/utils/exam_badge.dart';
import 'package:aplikasi_ujian/app/utils/soal_ujian_utils.dart';
import 'package:aplikasi_ujian/app/utils/statistik_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/detil_ujian_controller.dart';

final controller = Get.put(DetilUjianController());
final soalController = Get.put(SoalUjianController());

class DetilUjianView extends GetView<DetilUjianController> {
  const DetilUjianView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;
    if (controller.soalList.isEmpty) {
      controller.loadDummyData();
    }
    final examBadge =
        ExamBadge(examType: DetilUjianController.dataUjian.value?.label ?? "");
    final accentColor = examBadge.accentColor;
    final icon = examBadge.icon;
    final scrollController = ScrollController();

    return Obx(
      () {
        var item = DetilUjianController.dataUjian.value;
        return RawKeyboardListener(
          focusNode: FocusNode()..requestFocus(),
          onKey: (RawKeyEvent event) {
            if (event is RawKeyDownEvent &&
                event.logicalKey == LogicalKeyboardKey.escape) {
              Get.back();
            }
          },
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: AppBar(
                  backgroundColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  title: Text(
                    "${item?.label ?? ""} ${item?.mapel ?? ""}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      onPressed: () {},
                      tooltip: "Lainnya",
                      icon: const Icon(Icons.more_vert),
                    ),
                  ],
                  leading: IconButton(
                    tooltip: "Kembali",
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  elevation: 2,
                ),
              ),
            ),
            body: Padding(
              padding: EdgeInsets.fromLTRB(padding, 10, padding, 20),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                    backgroundColor:
                                        Colors.white.withOpacity(0.25),
                                    child: Icon(
                                      icon,
                                      size: 40,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 14),

                                  /// Nama Sekolah
                                  Text(
                                    "SMK Negeri 2 Mataram",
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
                                      _infoChip(Icons.book, item?.mapel ?? ""),
                                      _infoChip(
                                          Icons.event_note, item?.date ?? ""),
                                      _infoChip(Icons.article, "40 Soal"),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          LayoutBuilder(builder: (context, constraints) {
                            final isDesktop = constraints.maxWidth > 900;
                            final cardWidth = isDesktop
                                ? (constraints.maxWidth - 48) / 4
                                : (constraints.maxWidth - 24) / 2;
                            return Row(
                              children: [
                                Expanded(
                                  child: StatCard(
                                    title: "Tipe Ujian",
                                    value: item?.label ?? "",
                                    icon: Icons.fact_check,
                                    width: cardWidth,
                                    index: 0,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: StatCard(
                                    title: "Total Peserta",
                                    value: item?.peserta ?? "",
                                    icon: Icons.people,
                                    width: cardWidth,
                                    index: 1,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: StatCard(
                                    title: "Durasi",
                                    value: "90 Menit",
                                    icon: Icons.timer,
                                    width: cardWidth,
                                    index: 2,
                                  ),
                                ),
                              ],
                            );
                          }),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Kelas Yang Mengikuti",
                                style: TextStyle(
                                  fontSize: isDesktop ? 24 : 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (!AllMaterial.isSiswa)
                                TextButton(
                                  onPressed: () {
                                    HasilUjianController.dataUjian.value = item;
                                    Get.to(() => HasilUjianView());
                                  },
                                  child: Text(
                                    "Lihat Hasil",
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: isDesktop ? 20 : 10),
                          Scrollbar(
                            thumbVisibility: true,
                            controller: scrollController,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: SingleChildScrollView(
                                controller: scrollController,
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _kelasChip("XI RPL 1"),
                                    _kelasChip("XI RPL 2"),
                                    _kelasChip("XI TKJ 1"),
                                    _kelasChip("XI TKJ 2"),
                                    _kelasChip("XI MM"),
                                    _kelasChip("XI MPK"),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          if (!AllMaterial.isSiswa)
                            Column(
                              children: [
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Daftar Soal",
                                      style: TextStyle(
                                        fontSize: isDesktop ? 24 : 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (!AllMaterial.isSiswa)
                                      TextButton(
                                        onPressed: () {
                                          Get.to(() => SoalUjianView());
                                        },
                                        child: Text(
                                          "Kelola Soal",
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(height: isDesktop ? 20 : 10),
                                ...controller.soalList
                                    .asMap()
                                    .entries
                                    .map((entry) {
                                  final index = entry.key;
                                  final soal = entry.value;

                                  return SoalExpansionTile(
                                    index: index,
                                    soal: soal,
                                    onEdit: () {
                                      soalController.loadSoalToForm(
                                          soal, index);
                                      soalController.openFormDialog();
                                    },
                                    onDelete: () =>
                                        soalController.hapusSoal(index),
                                  );
                                }),
                              ],
                            ),
                          const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                  if (AllMaterial.isSiswa)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            color: AllMaterial.themeMode.value == ThemeMode.dark
                                ? null
                                : Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              if (AllMaterial.themeMode.value ==
                                  ThemeMode.light)
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.watch_later_outlined,
                                    size: 20,
                                    color: accentColor,
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item?.date ?? "",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .color,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item?.time ?? "",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .color
                                              ?.withOpacity(0.7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  Icon(Icons.timer_rounded,
                                      size: 20, color: accentColor),
                                  SizedBox(width: 6),
                                  Text(
                                    "01:25:12",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: accentColor,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        SafeArea(
                          child: SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                foregroundColor:
                                    Theme.of(context).colorScheme.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              icon: const Icon(Icons.play_arrow),
                              label: const Text(
                                "Ikuti Ujian",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                ],
              ),
            ),
          ),
        );
      },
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

  Widget _kelasChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: IgnorePointer(
        child: ActionChip(
          avatar: const Icon(
            Icons.school,
            size: 18,
            color: Colors.white,
          ),
          label: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: AllMaterial.themeMode.value == ThemeMode.dark
              ? AppColors.darkPrimary
              : AppColors.lightPrimary,
          elevation: 2,
          shadowColor: Colors.black26,
          pressElevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.transparent, width: 0),
          ),
          onPressed: () {},
        ),
      ),
    );
  }
}
