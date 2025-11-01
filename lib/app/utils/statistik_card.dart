import 'package:aplikasi_ujian/app/utils/app_colors.dart';
import 'package:aplikasi_ujian/app/utils/app_material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final double width;
  final int index;

  const StatCard({super.key, 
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
                AppColors.lightPrimary,
                AppColors.lightPrimary,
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
