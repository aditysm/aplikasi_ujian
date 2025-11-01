import 'package:flutter/material.dart';

class LihatSemuaCard extends StatefulWidget {
  final VoidCallback onPressed;

  const LihatSemuaCard({super.key, required this.onPressed});

  @override
  State<LihatSemuaCard> createState() => _LihatSemuaCardState();
}

class _LihatSemuaCardState extends State<LihatSemuaCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final accentColor = Colors.indigoAccent;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 320;
        final padding = isSmall ? 12.0 : 16.0;

        return MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          cursor: SystemMouseCursors.click,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              width: isSmall ? constraints.maxWidth : 280,
              decoration: BoxDecoration(
                color: isDark ? Colors.grey.shade900 : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: _isHovered
                    ? Border.all(
                        color: accentColor.withOpacity(0.6),
                        width: 0.8,
                      )
                    : null,
                boxShadow: [
                  if (_isHovered)
                    BoxShadow(
                      color: accentColor.withOpacity(0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  if (!isDark)
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: InkWell(
                onTap: widget.onPressed,
                borderRadius: BorderRadius.circular(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // header icon
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isSmall ? 20 : 28),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(isDark ? 0.15 : 0.08),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: AnimatedScale(
                        scale: _isHovered ? 1.15 : 1.0,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        child: Icon(
                          Icons.calendar_month_rounded,
                          size: isSmall ? 36 : 44,
                          color: accentColor,
                        ),
                      ),
                    ),

                    // isi ajakan
                    Padding(
                      padding: EdgeInsets.all(padding),
                      child: Column(
                        children: [
                          Text(
                            "Lihat Semua Jadwal",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: isSmall ? 16 : 18,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Temukan detail lengkap semua ujian dalam satu tempat.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isSmall ? 12 : 14,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton.icon(
                            iconAlignment: IconAlignment.end,
                            onPressed: widget.onPressed,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: accentColor,
                              side: BorderSide(
                                color: accentColor.withOpacity(0.6),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                            ),
                            label: const Text(
                              "Lihat Semua",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
