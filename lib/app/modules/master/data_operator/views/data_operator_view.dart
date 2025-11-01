// ignore_for_file: deprecated_member_use
import 'package:aplikasi_ujian/app/data/model/operator_model.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_loading.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:aplikasi_ujian/app/utils/master_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/data_operator_controller.dart';

final controller = Get.put(DataOperatorController());

class DataOperatorView extends GetView<DataOperatorController> {
  const DataOperatorView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 16.0;
    final theme = Theme.of(context);
    return RawKeyboardListener(
      focusNode: FocusNode()..requestFocus(),
      onKey: (RawKeyEvent event) {
        if (event is RawKeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape) {
          Get.back();
        }
      },
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: AppBar(
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                title: Text('Data Operator'),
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
                    if (DataOperatorController.isLoading.value &&
                        DataOperatorController.isLoadingFirst.value) {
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
                          // DataOperatorController.isLoadingFirst.value
                          // ? null
                          null,
                      // DataOperatorController.getAllAdminKlub(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return AppLoadingIndicator(showText: true);
                        } else {
                          return Obx(
                            () => MasterTable<OperatorModel>(
                              onResetFilter: () {
                                // controller.resetFilter();
                              },
                              countFilter: controller.countFilter,
                              isFilter: controller.isFilter,
                              isSearch: controller.isSearch,
                              currentPage: DataOperatorController.currentPage,
                              totalPage: DataOperatorController.pageCount,
                              totalRecord: DataOperatorController.recordCount,
                              onNextPage: () {
                                if (DataOperatorController.currentPage.value <
                                    DataOperatorController.pageCount.value) {
                                  DataOperatorController.currentPage.value++;
                                  // DataOperatorController.getAllAdminKlub();
                                }
                              },
                              onPrevPage: () {
                                if (DataOperatorController.currentPage.value >
                                    1) {
                                  DataOperatorController.currentPage.value--;
                                  // DataOperatorController.getAllAdminKlub();
                                }
                              },
                              selectedIndex: controller.selectedIndex,
                              onRowSelect: (index) {
                                controller.selectedIndex.value = index;
                              },
                              title: 'Kelola Data Operator',
                              columns: [
                                'Nama Lengkap',
                                'Username',
                              ],
                              data: controller.isSearch.value ||
                                      controller.isFilter.value
                                  ? DataOperatorController.filteredOperator
                                  : DataOperatorController.listAllOperator,
                              buildRowCells: (petugas, index) => [
                                Text(petugas.nama ?? "-"),
                                Text("${petugas.username}"),
                              ],
                              onTap: (index) {
                                // var data = controller.isFilter.value ||
                                //         controller.isSearch.value
                                //     ? DataOperatorController.filteredPetugas
                                //     : DataOperatorController.listAllPetugas;
                                // AllMaterial.openDetailDialog<OperatorModel>(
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
                                //   currentPage: DataOperatorController.currentPage,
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
                                HomeController.pageName.value = "Operator";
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
                                                    'Tambah Data Operator',
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: theme
                                                        .textTheme.titleLarge
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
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
                                              UserForm(controller: controller),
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
                                                icon:
                                                    Icon(Icons.assignment_add),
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
                                //     ? DataOperatorController.filteredAdmin
                                //     : DataOperatorController.listAdmin;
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
                                //     ? DataOperatorController.filteredPetugas
                                //     : DataOperatorController.listPetugas;
                                // controller.selectedIndex.value = index;
                                // controller.deleteAdminKlub(data[index].id ?? 0);
                              },
                              onSearch: (value) {
                                // DataOperatorController.searchAdminKlub(value ?? "");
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
                                //     if (DataOperatorController.currentPage.value != 1 &&
                                //         DataOperatorController.listAllAdmin.isNotEmpty) {
                                //       DataOperatorController.currentPage.value == 1;
                                //       DataOperatorController.getAllAdminKlub();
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
      ),
    );
  }
}

class UserForm extends StatelessWidget {
  final DataOperatorController controller;
  const UserForm({super.key, required this.controller});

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
      if (DataOperatorController.isLoading.value) {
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
              // Username
              inputField(
                TextField(
                  controller: controller.usernameC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan username",
                      error: controller.usernameError),
                ),
                label: "Username",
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

              // Full Name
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
            ],
          ),
        ),
      );
    });
  }
}
