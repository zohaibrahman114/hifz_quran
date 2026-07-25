import 'dart:io';

void main() {
  final buffer = StringBuffer();

  buffer.writeln("// AUTO GENERATED - DO NOT EDIT");
  buffer.writeln();

  buffer.writeln("class QcfFontManager {");

  buffer.writeln("  static String getFontFamily(int pageNumber) {");
  buffer.writeln("    switch(pageNumber) {");

  for (int i = 1; i <= 604; i++) {
    final page = i.toString().padLeft(3, '0');
    buffer.writeln("      case $i: return 'QCF_P$page';");
  }

  buffer.writeln("      default: return 'QCF_P001';");
  buffer.writeln("    }");
  buffer.writeln("  }");

  buffer.writeln("}");

  File("lib/quran_font/qcf_font_manager.dart")
      .writeAsStringSync(buffer.toString());

  print("✅ qcf_font_manager.dart generated successfully.");
}