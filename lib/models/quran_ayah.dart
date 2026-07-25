class QuranAyah {
  final int page;
  final int surahNumber;
  final String surahName;
  final int ayahNumber;
  final String text;

  QuranAyah({
    required this.page,
    required this.surahNumber,
    required this.surahName,
    required this.ayahNumber,
    required this.text,
  });

  factory QuranAyah.fromJson(Map<String, dynamic> json) {
    return QuranAyah(
      page: json["page"],
      surahNumber: json["surah_number"],
      surahName: json["surah_name"],
      ayahNumber: json["ayah_number"],
      text: json["text"],
    );
  }
}