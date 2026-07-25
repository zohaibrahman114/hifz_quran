import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/quran_ayah.dart';

class QuranService {
  Future<List<QuranAyah>> loadQuran() async {
    final jsonString =
        await rootBundle.loadString(
      'assets/quran/quran.json',
    );

    final List data = json.decode(jsonString);

    return data
        .map((e) => QuranAyah.fromJson(e))
        .toList();
  }
}