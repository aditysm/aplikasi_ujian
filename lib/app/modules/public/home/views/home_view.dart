// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:aplikasi_ujian/app/controllers/general_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_colors.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

final controller = Get.put(HomeController());

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 26.0;
    final double unifiedBorderRadius = 14.0;
    final isLargeScreen = MediaQuery.of(context).size.width >= 1024;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      HomeController.isLarge.value = isLargeScreen;
    });
    return WillPopScope(
      onWillPop: () {
        if (HomeController.selectedIndex.value != 0) {
          HomeController.selectedIndex.value = 0;
          HomeController.changePage(0);
          return Future.value(false);
        } else {
          return Future.value(false);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          toolbarHeight: kToolbarHeight + 20,
          title: Padding(
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      HomeController.changePage(0);
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          height: 30,
                          child: Image.asset(
                            "assets/logo/logo-cbt.png",
                            gaplessPlayback: true,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text("Examly"),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    // Dropdown Tahun Ajar
                    Material(
                      borderRadius: BorderRadius.circular(unifiedBorderRadius),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final isLargeScreen = isDesktop;
                          final iconSize = isLargeScreen ? 20.0 : 18.0;
                          final fontSize = isLargeScreen ? 14.0 : 12.0;
                          final paddingH = isLargeScreen ? 14.0 : 10.0;
                          final paddingV = isLargeScreen ? 10.0 : 10.0;

                          final childContent = Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Obx(
                                () => Icon(
                                  Icons.event_note,
                                  size: iconSize,
                                  color: AllMaterial.themeMode.value ==
                                          ThemeMode.light
                                      ? AppColors.lightPrimary
                                      : Colors.white,
                                ),
                              ),
                              if (isLargeScreen) const SizedBox(width: 6),
                              if (isLargeScreen)
                                Obx(() => Text(
                                      controller.selectedYear.value.isEmpty
                                          ? "Tahun Ajar"
                                          : controller.selectedYear.value,
                                      style: TextStyle(
                                        color: AllMaterial.themeMode.value ==
                                                ThemeMode.dark
                                            ? Colors.white
                                            : AppColors.lightPrimary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: fontSize,
                                      ),
                                    )),
                              const SizedBox(width: 4),
                              Obx(
                                () => Icon(
                                  Icons.arrow_drop_down,
                                  size: iconSize,
                                  color: AllMaterial.themeMode.value ==
                                          ThemeMode.light
                                      ? AppColors.lightPrimary
                                      : Colors.white,
                                ),
                              ),
                            ],
                          );

                          final years = ["2024/2025", "2025/2026", "2026/2027"];

                          return PopupMenuButton<String>(
                            onSelected: (value) {
                              controller.selectedYear.value = value;
                            },
                            itemBuilder: (context) => years.map((year) {
                              final isSelected =
                                  controller.selectedYear.value == year;
                              return PopupMenuItem(
                                value: year,
                                child: Row(
                                  children: [
                                    Icon(
                                      isSelected
                                          ? Icons.check_circle
                                          : Icons.circle_outlined,
                                      size: 18,
                                      color: isSelected
                                          ? const Color(0xFF3673FF)
                                          : Colors.grey.shade500,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      year,
                                      style: TextStyle(
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        color: isSelected
                                            ? const Color(0xFF3673FF)
                                            : controller.isDarkMode
                                                ? Colors.white
                                                : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                            tooltip: !isLargeScreen
                                ? (controller.selectedYear.value.isEmpty
                                    ? "Tahun Ajar"
                                    : controller.selectedYear.value)
                                : "",
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(unifiedBorderRadius),
                            ),
                            child: Obx(
                              () => Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: paddingH, vertical: paddingV),
                                decoration: BoxDecoration(
                                  color: AllMaterial.themeMode.value ==
                                          ThemeMode.dark
                                      ? Colors.white.withOpacity(0.08)
                                      : Colors.black.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(
                                      unifiedBorderRadius),
                                ),
                                child: childContent,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Tombol Logout
                    (isDesktop)
                        ? ElevatedButton.icon(
                            onPressed: () {
                              GeneralController.logout();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.colorError,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(unifiedBorderRadius),
                              ),
                              elevation: 0,
                            ),
                            icon: const Icon(Icons.logout, size: 18),
                            label: const Text(
                              "Keluar Aplikasi",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          )
                        : IconButton(
                            onPressed: () {
                              GeneralController.logout();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.colorError,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 0),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(unifiedBorderRadius),
                              ),
                              elevation: 0,
                            ),
                            icon: const Icon(Icons.logout, size: 18),
                          )
                  ],
                )
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  PageView(
                    controller: HomeController.pageController,
                    onPageChanged: (index) {
                      HomeController.changePage(index);
                    },
                    children: controller.pages,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Obx(() {
                        final isDark =
                            AllMaterial.themeMode.value == ThemeMode.dark;

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                            child: Material(
                              color: Colors.transparent,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutCubic,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.black.withOpacity(0.25)
                                      : Colors.white.withOpacity(0.25),
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.15),
                                    width: 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(
                                      controller.menuItems.length, (i) {
                                    final item = controller.menuItems[i];
                                    final isSelected =
                                        HomeController.selectedIndex.value == i;

                                    return Tooltip(
                                      message: isSelected ? "" : item["label"],
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        child: InkWell(
                                          borderRadius:
                                              BorderRadius.circular(24),
                                          onTap: () {
                                            HomeController.changePage(i);
                                          },
                                          splashColor: const Color(0xFF3673FF)
                                              .withOpacity(0.2),
                                          highlightColor: Colors.transparent,
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeOut,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? const Color(0xFF3673FF)
                                                      .withOpacity(0.15)
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                            ),
                                            child: Row(
                                              children: [
                                                AnimatedScale(
                                                  scale:
                                                      isSelected ? 1.15 : 1.0,
                                                  duration: const Duration(
                                                      milliseconds: 250),
                                                  curve: Curves.easeOut,
                                                  child: Icon(
                                                    item['icon'],
                                                    color: isSelected
                                                        ? const Color(
                                                            0xFF3673FF)
                                                        : isDark
                                                            ? Colors.white
                                                                .withOpacity(
                                                                    0.85)
                                                            : Colors.black
                                                                .withOpacity(
                                                                    0.7),
                                                    size: 20,
                                                  ),
                                                ),
                                                isSelected
                                                    ? Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 6),
                                                        child: Text(
                                                          item['label'],
                                                          style:
                                                              const TextStyle(
                                                            color: Color(
                                                                0xFF3673FF),
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      )
                                                    : const SizedBox.shrink(),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
