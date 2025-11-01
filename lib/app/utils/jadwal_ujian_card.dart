import 'package:aplikasi_ujian/app/utils/exam_badge.dart';
import 'package:flutter/material.dart';

class JadwalUjianCard extends StatefulWidget {
  final String label; // UAS, UTS, ANBK, TKA
  final String title;
  final String kelas;
  final String description;
  final String peserta;
  final String date;
  final String time;
  final VoidCallback onPressed;

  const JadwalUjianCard({
    super.key,
    required this.label,
    required this.date,
    required this.time,
    required this.kelas,
    required this.title,
    required this.description,
    required this.peserta,
    required this.onPressed,
  });

  @override
  State<JadwalUjianCard> createState() => _JadwalUjianCardState();
}

class _JadwalUjianCardState extends State<JadwalUjianCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final examBadge = ExamBadge(examType: widget.label);
    final accentColor = examBadge.accentColor;
    final icon = examBadge.icon;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 320;
        final titleSize = isSmall ? 15.0 : 18.0;
        final descSize = isSmall ? 12.0 : 14.0;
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
                      color: accentColor.withOpacity(0.2),
                      blurRadius: 16,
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
              child: Stack(
                children: [
                  InkWell(
                    onTap: widget.onPressed,
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // header icon
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(isSmall ? 16 : 24),
                          decoration: BoxDecoration(
                            color:
                                accentColor.withOpacity(isDark ? 0.15 : 0.08),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          child: AnimatedScale(
                            scale: _isHovered ? 1.2 : 1.0,
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOut,
                            child: Icon(
                              icon,
                              size: isSmall ? 32 : 40,
                              color: accentColor,
                            ),
                          ),
                        ),

                        // isi card
                        Padding(
                          padding: EdgeInsets.all(padding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // badge kelas
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 3),
                                decoration: BoxDecoration(
                                  color: accentColor
                                      .withOpacity(isDark ? 0.2 : 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  widget.kelas,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: accentColor,
                                    fontSize: isSmall ? 11 : 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // judul
                              Text(
                                widget.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: titleSize,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 6),

                              // deskripsi
                              Row(
                                children: [
                                  Icon(Icons.description_outlined,
                                      size: 14,
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black45),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      widget.description,
                                      style: TextStyle(
                                        fontSize: descSize,
                                        color: isDark
                                            ? Colors.white70
                                            : Colors.black54,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.watch_later_outlined,
                                      size: 14,
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black45),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      "${widget.date}, ${widget.time}",
                                      style: TextStyle(
                                        fontSize: descSize,
                                        color: isDark
                                            ? Colors.white70
                                            : Colors.black54,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // footer
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.people,
                                          size: 15,
                                          color: isDark
                                              ? Colors.white70
                                              : Colors.black45),
                                      const SizedBox(width: 4),
                                      Text(
                                        widget.peserta,
                                        style: TextStyle(
                                          fontSize: descSize,
                                          color: isDark
                                              ? Colors.white70
                                              : Colors.black45,
                                        ),
                                      ),
                                    ],
                                  ),
                                  isSmall
                                      ? IconButton(
                                          icon: Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            size: 16,
                                            color: accentColor,
                                          ),
                                          onPressed: widget.onPressed,
                                        )
                                      : OutlinedButton.icon(
                                          iconAlignment: IconAlignment.end,
                                          onPressed: widget.onPressed,
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: accentColor,
                                            side: BorderSide(
                                              color:
                                                  accentColor.withOpacity(0.6),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          icon: const Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            size: 16,
                                          ),
                                          label: const Text(
                                            "Detail",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        )
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  examBadge,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
