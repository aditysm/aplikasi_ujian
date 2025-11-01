import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ExamBadge extends StatelessWidget {
  final String examType;

  const ExamBadge({super.key, required this.examType});

  static final Map<String, Map<String, dynamic>> _examConfig = {
    "uas": {
      "color": Colors.deepPurple.shade400,
      "icon": CupertinoIcons.doc_text_fill,
    },
    "uts": {
      "color": Colors.teal.shade400,
      "icon": CupertinoIcons.pencil_circle_fill,
    },
    "anbk": {
      "color": Colors.indigo.shade300,
      "icon": CupertinoIcons.desktopcomputer,
    },
    "tka": {
      "color": Colors.deepOrange.shade300,
      "icon": CupertinoIcons.book_fill,
    },
    "try out": {
      "color": Colors.blueAccent.shade200,
      "icon": CupertinoIcons.square_list_fill,
    },
    "praktek": {
      "color": Colors.green.shade400,
      "icon": CupertinoIcons.hammer_fill,
    },
  };

  /// ambil konfigurasi sesuai jenis ujian
  Map<String, dynamic> get config {
    return _examConfig[examType.toLowerCase()] ??
        {
          "color": Colors.grey,
          "icon": Icons.help_outline_rounded,
        };
  }

  Color get accentColor => config["color"] as Color;
  IconData get icon => config["icon"] as IconData;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        decoration: BoxDecoration(
          color: accentColor,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(16),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          examType.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
