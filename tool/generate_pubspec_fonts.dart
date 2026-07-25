import 'dart:io';

void main() {
  final buffer = StringBuffer();
buffer.writeln('fonts:');
buffer.writeln();
  for (int i = 1; i <= 604; i++) {
    final page = i.toString().padLeft(3, '0');

    buffer.writeln('''
    - family: QCF_P$page
      fonts:
        - asset: assets/fonts/QCF_P$page.TTF
''');
  }

  File("pubspec_fonts.txt").writeAsStringSync(buffer.toString());

  print("✅ pubspec_fonts.txt generated successfully.");
}