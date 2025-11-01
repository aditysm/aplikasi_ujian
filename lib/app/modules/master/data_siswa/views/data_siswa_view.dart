// ignore_for_file: deprecated_member_use

import 'package:aplikasi_ujian/app/data/model/siswa_model.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_loading.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import '../controllers/data_siswa_controller.dart';

final controller = Get.put(DataSiswaController());

class DataSiswaView extends GetView<DataSiswaController> {
  const DataSiswaView({super.key});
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
              title: Text('Data Siswa'),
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
                  if (DataSiswaController.isLoading.value &&
                      DataSiswaController.isLoadingFirst.value) {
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
                        // DataSiswaController.isLoadingFirst.value
                        // ? null
                        null,
                    // DataSiswaController.getAllAdminKlub(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return AppLoadingIndicator(showText: true);
                      } else {
                        return Obx(
                          () => MasterTable<SiswaModel>(
                            onResetFilter: () {
                              // controller.resetFilter();
                            },
                            countFilter: controller.countFilter,
                            isFilter: controller.isFilter,
                            isSearch: controller.isSearch,
                            currentPage: DataSiswaController.currentPage,
                            totalPage: DataSiswaController.pageCount,
                            totalRecord: DataSiswaController.recordCount,
                            onNextPage: () {
                              if (DataSiswaController.currentPage.value <
                                  DataSiswaController.pageCount.value) {
                                DataSiswaController.currentPage.value++;
                                // DataSiswaController.getAllAdminKlub();
                              }
                            },
                            onPrevPage: () {
                              if (DataSiswaController.currentPage.value > 1) {
                                DataSiswaController.currentPage.value--;
                                // DataSiswaController.getAllAdminKlub();
                              }
                            },
                            selectedIndex: controller.selectedIndex,
                            onRowSelect: (index) {
                              controller.selectedIndex.value = index;
                            },
                            title: 'Kelola Data Siswa',
                            columns: [
                              'Nama Lengkap',
                              'NIS',
                              'Kelas',
                              'Jurusan',
                            ],
                            data: controller.isSearch.value ||
                                    controller.isFilter.value
                                ? DataSiswaController.filteredSiswa
                                : DataSiswaController.listAllSiswa,
                            buildRowCells: (petugas, index) => [
                              Text(petugas.namaSiswa ?? "-"),
                              Text(petugas.nis?.toString() ?? "-"),
                              Text("${petugas.namaKelas}"),
                              Text("${petugas.namaJurusan}"),
                            ],
                            onTap: (index) {
                              // var data = controller.isFilter.value ||
                              //         controller.isSearch.value
                              //     ? DataSiswaController.filteredPetugas
                              //     : DataSiswaController.listAllPetugas;
                              // AllMaterial.openDetailDialog<SiswaModel>(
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
                              //   currentPage: DataSiswaController.currentPage,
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
                              HomeController.pageName.value = "Siswa";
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
                                                  'Tambah Data Siswa',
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
                                            SiswaForm(controller: controller),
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
                              //     ? DataSiswaController.filteredAdmin
                              //     : DataSiswaController.listAdmin;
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
                              //     ? DataSiswaController.filteredPetugas
                              //     : DataSiswaController.listPetugas;
                              // controller.selectedIndex.value = index;
                              // controller.deleteAdminKlub(data[index].id ?? 0);
                            },
                            onSearch: (value) {
                              // DataSiswaController.searchAdminKlub(value ?? "");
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
                              //     if (DataSiswaController.currentPage.value != 1 &&
                              //         DataSiswaController.listAllAdmin.isNotEmpty) {
                              //       DataSiswaController.currentPage.value == 1;
                              //       DataSiswaController.getAllAdminKlub();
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

class SiswaForm extends StatelessWidget {
  final DataSiswaController controller;
  const SiswaForm({super.key, required this.controller});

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
        hintStyle: const TextStyle(fontWeight: FontWeight.normal),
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
      if (DataSiswaController.isLoading.value) {
        return const Center(
          child:
              AppLoadingIndicator(showText: true, message: "Memproses aksi..."),
        );
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              // Nama Lengkap
              inputField(
                TextField(
                  controller: controller.fullNameC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan nama lengkap",
                      error: controller.fullNameError),
                ),
                label: "Nama Lengkap",
                isImportant: true,
              ),

              // NIS
              inputField(
                TextField(
                  controller: controller.nisC,
                  keyboardType: TextInputType.number,
                  maxLength: 8,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan NIS (8 digit)",
                      error: controller.nisError),
                ),
                label: "NIS",
                isImportant: true,
              ),

              // Password
              inputField(
                Obx(() => TextField(
                      controller: controller.passwordC,
                      onChanged: (_) => controller.handleChange(),
                      obscureText: controller.obscurePassword.value,
                      decoration: inputDecoration("Masukkan password",
                              error: controller.passwordError)
                          .copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(controller.obscurePassword.value
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () => controller.obscurePassword.toggle(),
                        ),
                      ),
                    )),
                label: "Password",
                isImportant: true,
              ),

              // Dropdown Kelas
              inputField(
                Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedClass.value.isEmpty
                          ? null
                          : controller.selectedClass.value,
                      items: controller.kelasList
                          .map((k) => DropdownMenuItem(
                                value: k,
                                child: Text(k),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) controller.selectedClass.value = val;
                      },
                      decoration: inputDecoration("Pilih kelas",
                          error: controller.kelasError),
                    )),
                label: "Kelas",
                isImportant: true,
              ),

              // Dropdown Jurusan
              inputField(
                Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedJurusan.value.isEmpty
                          ? null
                          : controller.selectedJurusan.value,
                      items: controller.jurusanList
                          .map((j) => DropdownMenuItem(
                                value: j,
                                child: Text(j),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) controller.selectedJurusan.value = val;
                      },
                      decoration: inputDecoration("Pilih jurusan",
                          error: controller.jurusanError),
                    )),
                label: "Jurusan",
                isImportant: true,
              ),
            ],
          ),
        ),
      );
    });
  }
}
