import 'package:aplikasi_ujian/app/modules/menu/detil_ujian/controllers/detil_ujian_controller.dart';
import 'package:aplikasi_ujian/app/modules/menu/detil_ujian/views/detil_ujian_view.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_loading.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:aplikasi_ujian/app/utils/jadwal_ujian_card.dart';
import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/menu_ujian_controller.dart';

final controller = Get.put(MenuUjianController());

class MenuUjianView extends GetView<MenuUjianController> {
  const MenuUjianView({super.key});
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;

    return Stack(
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
                    size: Size(constraints.maxWidth, constraints.maxHeight),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(padding, 0, padding, 60),
          child: Obx(() {
            final tabs = [
              'Semua',
              'Sedang Berlangsung',
              'Akan Datang',
              'Selesai',
            ].obs;
            final isSmall = MediaQuery.of(context).size.width < 950;
            final theme = Theme.of(context);

            return DefaultTabController(
              length: tabs.length,
              child: Builder(
                builder: (context) {
                  final TabController tabCtrl =
                      DefaultTabController.of(context);

                  tabCtrl.addListener(
                    () {
                      if (!tabCtrl.indexIsChanging) {
                        controller.currentTab.value = tabs[tabCtrl.index];
                        if (controller.isSearch.value ||
                            controller.isFilter.value) {
                          // controller.resetFilterEvent();
                          controller.searchController.clear();
                          controller.searchQuery.value = "";
                        }
                      }
                    },
                  );

                  return Scaffold(
                    appBar: AppBar(
                      elevation: 0,
                      backgroundColor:
                          Theme.of(context).scaffoldBackgroundColor,
                      bottom: PreferredSize(
                        preferredSize: Size.fromHeight(
                            isSmall ? kToolbarHeight + 5 : kToolbarHeight - 40),
                        child: Obx(
                          () {
                            if (MenuUjianController.isLoading.value &&
                                MenuUjianController.isLoadingFirst.value) {
                              return SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: isSmall
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        (AllMaterial.isDesktop)
                                            ? SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  children: _buildActions(
                                                      isSmall, theme, context),
                                                ),
                                              )
                                            : Row(
                                                children: _buildActions(
                                                    isSmall, theme, context),
                                              ),
                                        const SizedBox(height: 5),
                                        TabBar(
                                          isScrollable: true,
                                          tabAlignment: TabAlignment.start,
                                          indicatorColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          tabs: tabs
                                              .map((t) => Tab(text: t))
                                              .toList(),
                                          dividerColor: theme.dividerColor
                                              .withOpacity(0.4),
                                        ),
                                      ],
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        TabBar(
                                          isScrollable: true,
                                          tabAlignment: TabAlignment.start,
                                          indicatorColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          tabs: tabs
                                              .map((t) => Tab(text: t))
                                              .toList(),
                                          dividerColor: theme.dividerColor
                                              .withOpacity(0.4),
                                        ),
                                        Row(
                                          children: _buildActions(
                                              isSmall, theme, context),
                                        ),
                                      ],
                                    ),
                            );
                          },
                        ),
                      ),
                    ),
                    body: Obx(
                      () {
                        if (MenuUjianController.isLoading.value &&
                            MenuUjianController.isLoadingFirst.value) {
                          return Container(
                            alignment: Alignment.center,
                            height: Get.height,
                            child: AppLoadingIndicator(
                              showText: true,
                              message: "Memuat data terbaru...",
                            ),
                          );
                        }
                        return FutureBuilder(
                          future: null,
                          // PertandinganMultiEventJuriController
                          //         .isLoadingFirst.value
                          //     ? null
                          //     : PertandinganMultiEventJuriController.getAllEvents(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return AppLoadingIndicator(showText: true);
                            } else {
                              return TabBarView(
                                children: tabs.map(
                                  (tab) {
                                    return Obx(
                                      () {
                                        final filtered =
                                            controller.filteredUjianPage;

                                        //  controller.isSearch.value ||
                                        //         controller.isFilter.value
                                        //     ? PertandinganMultiEventJuriController
                                        //         .filteredEvent
                                        //     : controller.filteredEvents;
                                        if (filtered.isEmpty) {
                                          return Center(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.edit_off_outlined,
                                                  size: AllMaterial.isDesktop
                                                      ? 96
                                                      : 50,
                                                  color: theme
                                                      .colorScheme.onSurface
                                                      .withOpacity(0.1),
                                                ),
                                                const SizedBox(height: 16),
                                                Obx(
                                                  () => Text(
                                                    controller.isFilter.value ||
                                                            controller
                                                                .isSearch.value
                                                        ? 'Tidak ditemukan'
                                                        : 'Belum Ada Jadwal Ujian',
                                                    style: theme
                                                        .textTheme.headlineSmall
                                                        ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: theme
                                                          .colorScheme.onSurface
                                                          .withOpacity(0.7),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  controller.isSearch.value ||
                                                          controller
                                                              .isFilter.value
                                                      ? 'Coba cari dengan kata kunci lain'
                                                      : AllMaterial.isSiswa
                                                          ? 'Semua data ujian akan tampil di sini.'
                                                          : 'Klik tombol "+ Tambah" untuk membuat ujian baru.',
                                                  textAlign: TextAlign.center,
                                                  style: theme
                                                      .textTheme.bodyMedium
                                                      ?.copyWith(
                                                    color: theme
                                                        .colorScheme.onSurface
                                                        .withOpacity(0.6),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        } else {
                                          return SingleChildScrollView(
                                            child: Padding(
                                              padding: const EdgeInsets.all(16),
                                              child: Wrap(
                                                spacing: 16,
                                                runSpacing: 16,
                                                children: List.generate(
                                                  filtered.length,
                                                  (index) {
                                                    final item =
                                                        filtered[index];
                                                    return LayoutBuilder(
                                                        builder: (context,
                                                            constraints) {
                                                      return ConstrainedBox(
                                                        constraints:
                                                            BoxConstraints(
                                                                maxWidth:
                                                                    Get.width /
                                                                        2.5),
                                                        child: JadwalUjianCard(
                                                          kelas:
                                                              item.kelas ?? "",
                                                          label:
                                                              item.label ?? "",
                                                          date: item.date ?? "",
                                                          time: item.time ?? "",
                                                          title:
                                                              "${item.label ?? ""} ${item.mapel ?? ""}",
                                                          description:
                                                              item.description ??
                                                                  "",
                                                          peserta:
                                                              item.peserta ??
                                                                  "",
                                                          onPressed: () {
                                                            DetilUjianController
                                                                .dataUjian
                                                                .value = item;
                                                            Get.to(() =>
                                                                DetilUjianView());
                                                          },
                                                        ),
                                                      );
                                                    });
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    );
                                  },
                                ).toList(),
                              );
                            }
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}

List<Widget> _buildActions(
    bool isSmall, ThemeData theme, BuildContext context) {
  return [
    (AllMaterial.isDesktop)
        ? ConstrainedBox(
            constraints: BoxConstraints(maxWidth: Get.width * 0.15),
            child: Container(
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchFocusNode.unfocus();
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          )
        : Expanded(
            child: Container(
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                        controller.searchFocusNode.unfocus();
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
    const SizedBox(width: 6),
    FilterActionBar(
      isSmall: isSmall,
      isFilter: controller.isFilter,
      countFilter: controller.countFilter,
      onFilter: () {
        // final statusFilter = FilterItem<String?>(
        //   label: "Status",
        //   type: FilterType.dropdown,
        //   options: InventarisController.listAllInventaris
        //       .map((e) => e.brand)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterStatus,
        // );

        // final tingkatFilter = FilterItem<String?>(
        //   label: "Tingkat",
        //   type: FilterType.dropdown,
        //   options: InventarisController.listAllInventaris
        //       .map((e) => e.brand)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterTingkat,
        // );

        // AllMaterial.openFilterDialog(
        //   title: "Event",
        //   context: context,
        //   onReset: () {
        //     controller.resetFilterEvent();
        //   },
        //   onApply: () {
        //     controller.filterEvent(
        //       status: controller.filterStatus.value,
        //       tingkat: controller.filterTingkat.value,
        //     );
        //   },
        //   items: [
        //     statusFilter.toWidget(
        //         context, (v) => controller.filterStatus.value = v),
        //     const SizedBox(height: 15),
        //     tingkatFilter.toWidget(
        //         context, (v) => controller.filterTingkat.value = v),
        //   ],
        // );
      },
      onResetFilter: () {
        // controller.resetFilterEvent();
        controller.searchController.clear();
        controller.searchQuery.value = "";
      },
    ),
    if (!AllMaterial.isSiswa)
      Row(
        children: [
          const SizedBox(width: 6),
          (HomeController.isLarge.value)
              ? ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah'),
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : ElevatedButton(
                  onPressed: () {
                    // controller.selectedIndex.value = -1;
                    // controller.openAdd();
                    // HomeController.pageName.value = "Inventaris";
                    // HomeController.selectedBeforeAdd.value =
                    //     HomeController.selectedIndex.value;
                    // HomeController.openTambahDataBaru(
                    //   items: ItemForm(
                    //     controller: controller,
                    //   ),
                    //   name: "Inventaris",
                    //   onSave: () {
                    //     // controller.saveInventaris();
                    //   },
                    //   onCancel: () {
                    //     // controller.clearForm();
                    //   },
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Icon(Icons.add, size: 18),
                ),
        ],
      ),
  ];
}
