import 'package:aplikasi_ujian/app/modules/public/home/views/home_view.dart';
import 'package:aplikasi_ujian/app/modules/public/login/views/login_view.dart';
import 'package:aplikasi_ujian/app/utils/app_colors.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:aplikasi_ujian/app/utils/loading_splash.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:get/get.dart';
import 'package:window_manager/window_manager.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id', null);

  if (AllMaterial.isDesktop) {
    await windowManager.ensureInitialized();

    windowManager.waitUntilReadyToShow(
      AllMaterial.windowOptions,
      () async {
        await windowManager.show();
        await windowManager.focus();
        await windowManager.isMaximized().then(
              (value) async => await windowManager.maximize(),
            );
      },
    );
  }

  await GetStorage.init();

  AllMaterial.themeMode.value = AllMaterial.box.read("themeMode") == "dark"
      ? ThemeMode.dark
      : ThemeMode.light;

  AllMaterial.role.value = AllMaterial.box.read("role") ?? "";
  runApp(
    Obx(
      () => GetMaterialApp(
        themeMode: AllMaterial.themeMode.value,
        debugShowCheckedModeBanner: false,
        title: "Examly - Solusi CBT Modern",
        home: LoadingSplashView(
          title: "Tunggu Sebentar!",
          animationAsset: 'assets/images/loading.json',
          onCompleted: () {
            final token = AllMaterial.box.read("token");
            if (token != null) {
              Get.offAll(() => HomeView());
            } else {
              Get.offAll(() => LoginView());
            }
          },
        ),
        getPages: AppPages.routes,
        theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: AppColors.lightPrimary,
          scaffoldBackgroundColor: AppColors.lightBackgroundAlt,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.lightBackground,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.lightText),
            titleTextStyle: TextStyle(
              color: AppColors.lightText,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: AppColors.lightText, fontSize: 16),
            bodyMedium: TextStyle(color: AppColors.lightText, fontSize: 14),
            bodySmall: TextStyle(color: AppColors.lightTextLight, fontSize: 12),
          ),
          dividerColor: AppColors.lightBorder,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightPrimary,
              foregroundColor: AppColors.lightTextInverse,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              textStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          colorScheme: const ColorScheme.light(
            primary: AppColors.lightPrimary,
            primaryContainer: AppColors.lightPrimaryVariant,
            surface: AppColors.lightBackground,
            onPrimary: AppColors.lightTextInverse,
            onSurface: AppColors.lightText,
            secondary: AppColors.lightSecondary,
            onSecondary: AppColors.lightTextInverse,
            error: AppColors.colorError,
            onError: AppColors.lightTextInverse,
          ),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: AppColors.darkPrimary,
          scaffoldBackgroundColor: AppColors.darkBackground,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.darkBackgroundAlt,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.darkText),
            titleTextStyle: TextStyle(
              color: AppColors.darkText,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: AppColors.darkText, fontSize: 16),
            bodyMedium: TextStyle(color: AppColors.darkText, fontSize: 14),
            bodySmall: TextStyle(color: AppColors.darkTextLight, fontSize: 12),
          ),
          dividerColor: AppColors.darkBorder,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkPrimary,
              foregroundColor: AppColors.darkText,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              textStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          colorScheme: const ColorScheme.dark(
            primary: AppColors.darkPrimary,
            primaryContainer: AppColors.darkPrimaryVariant,
            surface: AppColors.darkBackgroundAlt,
            onPrimary: AppColors.darkText,
            onSurface: AppColors.darkText,
            secondary: AppColors.darkSecondary,
            onSecondary: AppColors.darkText,
            error: AppColors.colorError,
            onError: AppColors.darkText,
          ),
        ),
      ),
    ),
  );
}
