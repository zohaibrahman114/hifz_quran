import 'package:flutter/material.dart';
import '../quran_font/qcf_font_manager.dart';
class QuranLine extends StatelessWidget {
  final Map<String, dynamic> line;
  final int pageNumber;

  const QuranLine({
  super.key,
  required this.line,
  required this.pageNumber,
});

  @override
  Widget build(BuildContext context) {
    if (line["text"] == null) {
      return const SizedBox();
    }

    String quranText = "";

    if (line["words"] != null) {
      for (var word in line["words"]) {
        quranText += "${word["qpcV1"]} ";
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        quranText,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: TextStyle(
  fontFamily: QcfFontManager.getFontFamily(pageNumber),
  fontSize: 34,
  height: 2,
  color: Colors.black87,
),
      ),
    );
  }
}