import 'package:aplikasi_ujian/app/modules/master/data_kelas/views/data_kelas_view.dart';
import 'package:aplikasi_ujian/app/modules/master/data_operator/views/data_operator_view.dart';
import 'package:aplikasi_ujian/app/modules/master/data_jurusan/views/data_jurusan_view.dart';
import 'package:aplikasi_ujian/app/modules/master/data_mapel/views/data_mapel_view.dart';
import 'package:aplikasi_ujian/app/modules/master/data_siswa/views/data_siswa_view.dart';
import 'package:aplikasi_ujian/app/modules/menu/dashboard/views/dashboard_view.dart';
import 'package:aplikasi_ujian/app/modules/menu/menu_ujian/views/menu_ujian_view.dart';
import 'package:aplikasi_ujian/app/modules/public/pengaturan/views/pengaturan_view.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var hoveredIndex = 3.obs;
  static final HomeController instance = Get.find();
  final selectedYear = "2025/2026".obs;
  static final RxInt selectedIndex = 0.obs;
  static final RxInt selectedBeforeAdd = 0.obs;
  static var isLarge = false.obs;
  static final RxString pageName = ''.obs;
  static var isPageEdit = false.obs;
  static var isOpenInput = false.obs;
  static final Rxn<Widget> items = Rxn<Widget>();
  static final Rxn<VoidCallback> onSave = Rxn<VoidCallback>();
  static final Rxn<VoidCallback> onCancel = Rxn<VoidCallback>();
  static var isChangedInput = false.obs;

  static var isRefresh = false.obs;

  static final pageController = PageController();
  static final RxBool isPageAnimating = false.obs;

  static Future<void> changePage(int index) async {
    if (!pageController.hasClients) {
      selectedIndex.value = index;
      return;
    }

    final current = (pageController.hasClients
            ? (pageController.page ?? pageController.initialPage.toDouble())
            : selectedIndex.value.toDouble())
        .round();
    if (current == index) {
      selectedIndex.value = index;
      return;
    }

    if (isPageAnimating.value) {
      pageController.jumpToPage(index);
      return;
    }

    try {
      isPageAnimating.value = true;
      await pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeInOut,
      );
    } finally {
      isPageAnimating.value = false;
    }
  }

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }

  bool get isDarkMode => AllMaterial.themeMode.value == ThemeMode.dark;

  static void toggleTheme(bool isOn) {
    final mode = isOn ? ThemeMode.dark : ThemeMode.light;
    AllMaterial.themeMode.value = mode;
    Get.changeThemeMode(mode);
    AllMaterial.box.write("themeMode", mode.toString().split('.').last);
  }

  static Future<void> onRefresh() async {}

  static void openTambahDataBaru({
    required Widget items,
    bool? isEdit,
    VoidCallback? onSave,
    VoidCallback? onCancel,
    String? name,
    RxBool? isChanged,
  }) {
    HomeController.items.value = items;
    HomeController.onSave.value = onSave;
    HomeController.onCancel.value = onCancel;
    HomeController.isPageEdit.value = isEdit ?? false;
    pageName.value = name ?? "Data Baru";
    HomeController.isOpenInput.value = true;
    if (isChanged != null) HomeController.isChangedInput = isChanged;
    changePage(98);
  }

  int get totalPageCount =>
      menuItems.length + masterItems.length + bottomItems.length;

  List<Widget> get pages {
    return [
      if (!AllMaterial.isOperator) DashboardView(),
      MenuUjianView(),
      PengaturanView(),
    ];
  }

  List<Map<String, dynamic>> get menuItems {
    return [
      if (!AllMaterial.isOperator)
        {
          'icon': Icons.dashboard_outlined,
          'iconSelected': Icons.dashboard,
          'label': 'Dashboard'
        },
      {
        'icon': Icons.assignment_outlined,
        'iconSelected': Icons.assignment,
        'label': 'Jadwal Ujian'
      },
      {
        'icon': Icons.settings_outlined,
        'iconSelected': Icons.settings,
        'label': 'Pengaturan'
      },
    ];
  }

  List<Map<String, dynamic>> get masterItems {
    if (AllMaterial.role.value.contains("admin")) {
      return [
        {
          'icon': Icons.co_present_outlined,
          'iconSelected': Icons.co_present_rounded,
          'label': 'Data Operator',
          'page': DataOperatorView()
        },
        {
          'icon': Icons.school_outlined,
          'iconSelected': Icons.school,
          'label': 'Data Jurusan',
          'page': DataJurusanView()
        },
        {
          'icon': Icons.meeting_room_outlined,
          'iconSelected': Icons.meeting_room,
          'label': 'Data Kelas',
          'page': DataKelasView()
        },
        {
          'icon': Icons.book_outlined,
          'iconSelected': Icons.book,
          'label': 'Data Mapel',
          'page': DataMapelView()
        },
        {
          'icon': Icons.people_outline,
          'iconSelected': Icons.people,
          'label': 'Data Siswa',
          'page': DataSiswaView()
        },
      ];
    } else {
      return [];
    }
  }

  final bottomItems = [
    {
      'icon': Icons.settings_outlined,
      'iconSelected': Icons.settings,
      'label': 'Pengaturan'
    },
    {
      'icon': Icons.logout_outlined,
      'iconSelected': Icons.logout,
      'label': 'Logout'
    },
  ];
}
