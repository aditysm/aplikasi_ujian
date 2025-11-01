import 'package:aplikasi_ujian/app/controllers/general_controller.dart';
import 'package:aplikasi_ujian/app/modules/public/home/controllers/home_controller.dart';
import 'package:aplikasi_ujian/app/utils/app_colors.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:aplikasi_ujian/app/utils/glow_painter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/pengaturan_controller.dart';

final controller = Get.put(PengaturanController());
final homeController = Get.put(HomeController());

class PengaturanView extends GetView<PengaturanController> {
  const PengaturanView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final padding = isDesktop ? 180.0 : 26.0;

    return Scaffold(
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
          ListView(
            padding: EdgeInsets.symmetric(horizontal: padding, vertical: 24),
            children: [
              const SectionHeader(title: 'Tampilan'),
              Obx(
                () => SettingTile(
                  title: 'Mode Gelap',
                  leading: Icon(AllMaterial.themeMode.value == ThemeMode.dark
                      ? Icons.dark_mode
                      : Icons.light_mode),
                  trailing: Switch(
                    activeColor: Colors.white,
                    value: homeController.isDarkMode,
                    onChanged: HomeController.toggleTheme,
                    activeTrackColor: AppColors.lightPrimary,
                  ),
                  onTap: () =>
                      HomeController.toggleTheme(!homeController.isDarkMode),
                ),
              ),
              const SizedBox(height: 32),
              const SectionHeader(title: 'Tentang Aplikasi'),
              SettingTile(
                leading: Icon(Icons.verified_user),
                title: 'Versi',
                subtitle: '1.0.0',
              ),
              const SizedBox(height: 32),
              const SectionHeader(title: 'Otoritas'),
              SettingTile(
                title: 'Logout',
                subtitle: "Keluar dari Akun saat ini.",
                leading: Icon(Icons.meeting_room_rounded),
                onTap: () => GeneralController.logout(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
          color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
        ),
      ),
    );
  }
}

class SettingTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? leading;
  final VoidCallback? onTap;
  final bool? isFatal;

  const SettingTile({
    super.key,
    required this.title,
    this.subtitle,
    this.isFatal = false,
    this.trailing,
    this.leading,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: Card(
        elevation: 0,
        color: theme.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                if (leading != null) leading!,
                if (leading != null) const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (subtitle != null) const SizedBox(height: 4),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(0.7),
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
