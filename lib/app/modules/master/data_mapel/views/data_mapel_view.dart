// ignore_for_file: deprecated_member_use

import 'package:aplikasi_ujian/app/data/model/mata_pelajaran_model.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_loading.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import '../controllers/data_mapel_controller.dart';

final controller = Get.put(DataMapelController());

class DataMapelView extends GetView<DataMapelController> {
  const DataMapelView({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;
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
              title: Text('Data Mapel'),
              centerTitle: true,
              leading: IconButton(
                tooltip: "Kembali",
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.arrow_back),
              ),
              elevation: 2,
            ),
          ),
        ),
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return IgnorePointer(
                    child: CustomPaint(
                      painter: GlowPainter(),
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                  padding, isDesktop ? 20 : 10, padding, 20),
              child: Obx(
                () {
                  if (DataMapelController.isLoading.value &&
                      DataMapelController.isLoadingFirst.value) {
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
                    future:
                        // DataMapelController.isLoadingFirst.value
                        // ? null
                        null,
                    // DataMapelController.getAllAdminKlub(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return AppLoadingIndicator(showText: true);
                      } else {
                        return Obx(
                          () => MasterTable<MataPelajaranModel>(
                            onResetFilter: () {
                              // controller.resetFilter();
                            },
                            countFilter: controller.countFilter,
                            isFilter: controller.isFilter,
                            isSearch: controller.isSearch,
                            currentPage: DataMapelController.currentPage,
                            totalPage: DataMapelController.pageCount,
                            totalRecord: DataMapelController.recordCount,
                            onNextPage: () {
                              if (DataMapelController.currentPage.value <
                                  DataMapelController.pageCount.value) {
                                DataMapelController.currentPage.value++;
                                // DataMapelController.getAllAdminKlub();
                              }
                            },
                            onPrevPage: () {
                              if (DataMapelController.currentPage.value > 1) {
                                DataMapelController.currentPage.value--;
                                // DataMapelController.getAllAdminKlub();
                              }
                            },
                            selectedIndex: controller.selectedIndex,
                            onRowSelect: (index) {
                              controller.selectedIndex.value = index;
                            },
                            title: 'Kelola Data Mapel',
                            columns: ['Nama Mapel', 'Status'],
                            data: controller.isSearch.value ||
                                    controller.isFilter.value
                                ? DataMapelController.filteredMapel
                                : DataMapelController.listAllMapel,
                            buildRowCells: (petugas, index) => [
                              Text(petugas.namaMapel ?? "-"),
                              Text(petugas.aktif ?? false
                                  ? "Aktif"
                                  : "Tidak Aktif"),
                            ],
                            onTap: (index) {
                              // var data = controller.isFilter.value ||
                              //         controller.isSearch.value
                              //     ? DataMapelController.filteredPetugas
                              //     : DataMapelController.listAllPetugas;
                              // AllMaterial.openDetailDialog<MataPelajaranModel>(
                              //   onEdit: () {
                              //     // controller.idAdmin.value = data[index].id ?? 0;
                              //     // controller.openEdit();
                              //     // controller.selectedIndex.value = index;
                              //     // HomeController.pageName.value = "Admin Klub";
                              //     // HomeController.selectedBeforeAdd.value =
                              //     //     HomeController.selectedIndex.value;
                              //     // HomeController.openTambahDataBaru(
                              //     //   isChanged: controller.hasChanged,
                              //     //   isEdit: true,
                              //     //   items: AdminKlubForm(
                              //     //     controller: controller,
                              //     //   ),
                              //     //   name: "Admin Klub",
                              //     //   onSave: () {
                              //     //     controller.saveAdminKlub();
                              //     //   },
                              //     //   onCancel: () {
                              //     //     controller.clearForm();
                              //     //   },
                              //     // );
                              //   },
                              //   onDelete: () {
                              //     // controller.selectedIndex.value = index;
                              //     // controller.deleteAdminKlub(data[index].id ?? 0);
                              //   },
                              //   currentPage: DataMapelController.currentPage,
                              //   context: context,
                              //   index: index,
                              //   columns: [
                              //     'Nama Lengkap',
                              //     'Username',
                              //     'Department',
                              //     'Sedang aktif',
                              //     'Dibuat',
                              //   ],
                              //   buildRowCells: (petugas, index) => [
                              //     Text(petugas.fullName ?? "-"),
                              //     Text(petugas.username ?? "-"),
                              //     Text(petugas.department ?? "-"),
                              //     Text("${petugas.isActive ?? false}"),
                              //     Text(
                              //         petugas.createdAt?.toTanggalIndonesia ?? "-"),
                              //   ],
                              //   row: data[index],
                              // );
                            },
                            onAddData: () {
                              HomeController.pageName.value = "Mapel";
                              HomeController.selectedBeforeAdd.value =
                                  HomeController.selectedIndex.value;
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => Center(
                                  child: ConstrainedBox(
                                    constraints:
                                        const BoxConstraints(maxWidth: 500),
                                    child: Material(
                                      borderRadius: BorderRadius.circular(12),
                                      clipBehavior: Clip.antiAlias,
                                      child: Padding(
                                        padding: const EdgeInsets.all(25),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Tambah Data Mapel',
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: theme
                                                      .textTheme.titleLarge
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                                SizedBox(width: 15),
                                                IconButton(
                                                  tooltip: "Tutup",
                                                  onPressed: () => Get.back(),
                                                  icon: Icon(Icons.clear),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 15),
                                            MapelForm(controller: controller),
                                            const SizedBox(height: 15),
                                            ElevatedButton.icon(
                                              style: ElevatedButton.styleFrom(
                                                fixedSize: Size(
                                                    Get.width,
                                                    theme.buttonTheme.height +
                                                        5),
                                              ),
                                              onPressed: () {
                                                Get.back();
                                              },
                                              icon: Icon(Icons.assignment_add),
                                              label: Text(
                                                'Simpan Data',
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                              // HomeController.openTambahDataBaru(
                              //   isChanged: controller.hasChanged,
                              //   items: UserForm(
                              //     controller: controller,
                              //   ),
                              //   name: "Petugas",
                              //   onSave: () {
                              //     // controller.saveAdminKlub();
                              //   },
                              //   onCancel: () {
                              //     // controller.clearForm();
                              //   },
                              // );
                            },
                            onEdit: (index) {
                              // var data = controller.isFilter.value ||
                              //         controller.isSearch.value
                              //     ? DataMapelController.filteredAdmin
                              //     : DataMapelController.listAdmin;
                              // controller.idAdmin.value = data[index].id ?? 0;
                              // controller.openEdit();
                              // controller.selectedIndex.value = index;
                              // HomeController.pageName.value = "Admin Klub";
                              // HomeController.selectedBeforeAdd.value =
                              //     HomeController.selectedIndex.value;
                              // HomeController.openTambahDataBaru(
                              //   isChanged: controller.hasChanged,
                              //   isEdit: true,
                              //   items: AdminKlubForm(
                              //     controller: controller,
                              //   ),
                              //   name: "Admin Klub",
                              //   onSave: () {
                              //     controller.saveAdminKlub();
                              //   },
                              //   onCancel: () {
                              //     controller.clearForm();
                              //   },
                              // );
                            },
                            onDelete: (index) {
                              // var data = controller.isFilter.value ||
                              //         controller.isSearch.value
                              //     ? DataMapelController.filteredPetugas
                              //     : DataMapelController.listPetugas;
                              // controller.selectedIndex.value = index;
                              // controller.deleteAdminKlub(data[index].id ?? 0);
                            },
                            onSearch: (value) {
                              // DataMapelController.searchAdminKlub(value ?? "");
                            },
                            onShare: () {},
                            showAction: true,
                            showFilter: true,
                            onFilter: () {
                              // var klub = KlubController.listAllKlub;

                              // if (klub.isEmpty &&
                              //     KlubController.isLoadingFirst.isFalse) {
                              //   KlubController.getAllKlub();
                              // }
                              // final klubFilter = FilterItem<int>(
                              //   label: "Tim Asal",
                              //   type: FilterType.dropdown,
                              //   menuItems: KlubController.listAllKlub
                              //       .map(
                              //         (k) => DropdownMenuItem<int>(
                              //           value: k.id,
                              //           child: Text(k.namaTeam ?? ''),
                              //         ),
                              //       )
                              //       .toList(),
                              //   value: controller.filterIdKlub,
                              // );

                              // AllMaterial.openFilterDialog(
                              //   title: "Admin Klub",
                              //   context: context,
                              //   onReset: () {
                              //     controller.resetFilter();
                              //   },
                              //   onApply: () {
                              //     if (DataMapelController.currentPage.value != 1 &&
                              //         DataMapelController.listAllAdmin.isNotEmpty) {
                              //       DataMapelController.currentPage.value == 1;
                              //       DataMapelController.getAllAdminKlub();
                              //     }
                              //     controller.filterAdminKlub(
                              //       team: controller.filterIdKlub.value,
                              //     );
                              //   },
                              //   items: [
                              //     klubFilter.toWidget(context, (v) {
                              //       controller.filterIdKlub.value = v ?? 0;
                              //     }),
                              //   ],
                              // );
                            },
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MapelForm extends StatelessWidget {
  final DataMapelController controller;
  const MapelForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    InputDecoration inputDecoration(String hint, {RxString? error}) {
      return InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: theme.cardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: theme.dividerColor.withOpacity(0.4),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
        errorText: error == null || error.value.isEmpty ? null : error.value,
      );
    }

    Widget inputField(Widget child,
        {required String label, bool isImportant = false}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500)),
              const SizedBox(width: 4),
              if (isImportant)
                Text("*",
                    style:
                        theme.textTheme.bodyLarge?.copyWith(color: Colors.red)),
            ],
          ),
          const SizedBox(height: 5),
          child,
        ],
      );
    }

    return Obx(() {
      if (DataMapelController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              // Nama Mapel
              inputField(
                TextField(
                  controller: controller.namaMapelC,
                  // onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan nama mapel",
                      error: controller.namaMapelError),
                ),
                label: "Nama Mapel",
                isImportant: true,
              ),

              // Aktif / Tidak
              inputField(
                Obx(
                  () => ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () {
                      controller.isAktif.toggle();
                    },
                    title: Text(
                      controller.isAktif.value ? "Aktif" : "Tidak Aktif",
                      style: theme.textTheme.bodyMedium,
                    ),
                    trailing: Switch(
                      value: controller.isAktif.value,
                      onChanged: (val) {
                        controller.isAktif.value = val;
                        // controller.handleChange();
                      },
                    ),
                  ),
                ),
                label: "Status",
              ),
            ],
          ),
        ),
      );
    });
  }
}
