import 'package:aplikasi_ujian/app/modules/menu/detil_ujian/controllers/detil_ujian_controller.dart';
import 'package:aplikasi_ujian/app/modules/menu/detil_ujian/views/detil_ujian_view.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:aplikasi_ujian/app/utils/jadwal_ujian_card.dart';
import 'package:aplikasi_ujian/app/utils/lihat_selengkapnya.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

final homeController = Get.put(HomeController());

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final controller = Get.put(DashboardController());
    final scrollController = ScrollController();
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 1000;
            final padding = isDesktop ? 180.0 : 26.0;

            return SingleChildScrollView(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return IgnorePointer(
                          child: Opacity(
                            opacity: 0.3,
                            child: CustomPaint(
                              painter: GlowPainter(),
                              size: Size(
                                  constraints.maxWidth, constraints.maxHeight),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 60),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(
                          () => Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: padding,
                              vertical: isDesktop ? 40 : 24,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AllMaterial.themeMode.value ==
                                        ThemeMode.dark
                                    ? [
                                        const Color(0xFF1E293B),
                                        const Color(0xFF0F172A),
                                      ]
                                    : [
                                        const Color(0xFF3673FF),
                                        const Color(0xFF4F46E5),
                                      ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Dashboard Statistik",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isDesktop ? 24 : 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    final isDesktop =
                                        constraints.maxWidth > 900;
                                    final cardWidth = isDesktop
                                        ? (constraints.maxWidth - 48) / 4
                                        : (constraints.maxWidth - 24) / 2;

                                    return Wrap(
                                      spacing: 16,
                                      runSpacing: 16,
                                      children: [
                                        _StatCard(
                                            title: "Total Siswa",
                                            value: "320",
                                            icon: Icons.people,
                                            width: cardWidth,
                                            index: 0),
                                        _StatCard(
                                            title: "Ujian Selesai",
                                            value: "245",
                                            icon: Icons.check_circle,
                                            width: cardWidth,
                                            index: 1),
                                        _StatCard(
                                            title: "Mata Pelajaran",
                                            value: "20",
                                            icon: Icons.book,
                                            width: cardWidth,
                                            index: 2),
                                        _StatCard(
                                          title: "Kelas Terdata",
                                          value: "24",
                                          icon: Icons.meeting_room,
                                          width: cardWidth,
                                          index: 3,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (homeController.masterItems.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: padding,
                              vertical: isDesktop ? 25 : 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Master Data",
                                  style: TextStyle(
                                    fontSize: isDesktop ? 24 : 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Obx(() {
                                  final isDark = AllMaterial.themeMode.value ==
                                      ThemeMode.dark;
                                  final screenWidth =
                                      MediaQuery.of(context).size.width;
                                  final columns = isDesktop
                                      ? homeController.masterItems.length == 6
                                          ? 6
                                          : 5
                                      : 3;
                                  final cardSpacing = 24.0;
                                  final cardWidth = (screenWidth -
                                          padding * 2 -
                                          (columns - 1) * cardSpacing) /
                                      columns;

                                  return Wrap(
                                    spacing: cardSpacing,
                                    runSpacing: cardSpacing,
                                    children: List.generate(
                                      homeController.masterItems.length,
                                      (index) {
                                        final item =
                                            homeController.masterItems[index];
                                        final isHovered =
                                            homeController.hoveredIndex.value ==
                                                index;

                                        return MouseRegion(
                                          onEnter: (_) => homeController
                                              .hoveredIndex.value = index,
                                          onExit: (_) => homeController
                                              .hoveredIndex.value = -1,
                                          cursor: SystemMouseCursors.click,
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeOutCubic,
                                            width: cardWidth,
                                            constraints: const BoxConstraints(
                                                minHeight: 140),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(18),
                                              gradient: LinearGradient(
                                                colors: isDark
                                                    ? [
                                                        Colors.white
                                                            .withOpacity(0.2),
                                                        Colors.white
                                                            .withOpacity(0.2)
                                                      ]
                                                    : [
                                                        Colors.white,
                                                        Colors.grey.shade100
                                                      ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                              border: Border.all(
                                                color: isHovered
                                                    ? const Color(0xFF3673FF)
                                                        .withOpacity(0.8)
                                                    : Colors.transparent,
                                                width: 1.5,
                                              ),
                                              boxShadow: [
                                                if (isHovered)
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF3673FF)
                                                            .withOpacity(0.2),
                                                    blurRadius: 20,
                                                    offset: const Offset(0, 8),
                                                  ),
                                              ],
                                            ),
                                            child: Transform.translate(
                                              offset: Offset(
                                                  0, isHovered ? -3.5 : 0),
                                              child: Transform.scale(
                                                scale: isHovered ? 1.01 : 1.0,
                                                child: Material(
                                                  color: Colors.transparent,
                                                  child: InkWell(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            18),
                                                    onTap: () {
                                                      Get.to(() => item["page"]
                                                          as Widget);
                                                    },
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              20),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          AnimatedScale(
                                                            duration:
                                                                const Duration(
                                                                    milliseconds:
                                                                        250),
                                                            curve: Curves
                                                                .easeOutBack,
                                                            scale: isHovered
                                                                ? 1.1
                                                                : 1.0,
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(14),
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    const LinearGradient(
                                                                  colors: [
                                                                    Color(
                                                                        0xFF4F8BFF),
                                                                    Color(
                                                                        0xFF3673FF)
                                                                  ],
                                                                  begin: Alignment
                                                                      .topLeft,
                                                                  end: Alignment
                                                                      .bottomRight,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            14),
                                                                boxShadow: [
                                                                  if (isHovered)
                                                                    BoxShadow(
                                                                      color: const Color(
                                                                              0xFF3673FF)
                                                                          .withOpacity(
                                                                              0.35),
                                                                      blurRadius:
                                                                          12,
                                                                      offset:
                                                                          const Offset(
                                                                              0,
                                                                              4),
                                                                    ),
                                                                ],
                                                              ),
                                                              child: Icon(
                                                                item['icon'],
                                                                color: Colors
                                                                    .white,
                                                                size: isDesktop
                                                                    ? 34
                                                                    : 28,
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              height: 14),
                                                          Text(
                                                            item['label'],
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color: isDark
                                                                  ? Colors.white
                                                                  : const Color(
                                                                      0xFF1E293B),
                                                              fontSize:
                                                                  isDesktop
                                                                      ? 15
                                                                      : 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: padding,
                            vertical: isDesktop ? 20 : 12,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Jadwal Ujian",
                                    style: TextStyle(
                                      fontSize: isDesktop ? 24 : 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      HomeController.changePage(1);
                                    },
                                    child: Text(
                                      "Lihat Semua",
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Scrollbar(
                                thumbVisibility: true,
                                controller: scrollController,
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(
                                      DashboardController.listAllUjian.length +
                                          1,
                                      (index) {
                                        if (index ==
                                            DashboardController
                                                .listAllUjian.length) {
                                          return LihatSemuaCard(
                                            onPressed: () {
                                              HomeController.changePage(1);
                                            },
                                          );
                                        }

                                        var item = DashboardController
                                            .listAllUjian[index];

                                        return Material(
                                          color: Colors.transparent,
                                          child: JadwalUjianCard(
                                            kelas: item.kelas ?? "",
                                            label: item.label ?? "",
                                            date: item.date ?? "",
                                            time: item.time ?? "",
                                            title:
                                                "${item.label ?? ""} ${item.mapel ?? ""}",
                                            description: item.description ?? "",
                                            peserta: item.peserta ?? "",
                                            onPressed: () {
                                              DetilUjianController
                                                  .dataUjian.value = item;
                                              Get.to(() => DetilUjianView());
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final double width;
  final int index;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.width,
    required this.index,
  });

  static final List<List<Color>> accentGradients = [
    [Color(0xFF5A77FF), Color(0xFF2A3EB1)],
    [Color(0xFF4DD0E1), Color(0xFF00838F)],
    [Color(0xFFE57373), Color(0xFFC62828)],
    [Color(0xFFFFB74D), Color(0xFFF57C00)],
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Obx(() {
      final isDark = AllMaterial.themeMode.value == ThemeMode.dark;

      final gradientColors = accentGradients[index % accentGradients.length];

      final backgroundGradient = isDark
          ? LinearGradient(
              colors: [
                gradientColors[0].withOpacity(0.3),
                gradientColors[1].withOpacity(0.5),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          : LinearGradient(
              colors: [
                Colors.white.withOpacity(0.15),
                Colors.white.withOpacity(0.15),
              ],
            );

      final iconBackground = isDark
          ? LinearGradient(
              colors: [
                gradientColors[0].withOpacity(0.6),
                gradientColors[1].withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          : LinearGradient(
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.grey.shade100.withOpacity(0.2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            );

      return Container(
        width: width,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: backgroundGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isDark
              ? [
                  BoxShadow(
                    color: gradientColors[1].withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(isDesktop ? 10 : 6),
              decoration: BoxDecoration(
                gradient: iconBackground,
                borderRadius: BorderRadius.circular(12),
                boxShadow: isDark
                    ? [
                        BoxShadow(
                          color: gradientColors[1].withOpacity(0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: isDesktop ? 26 : 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
