import 'dart:convert';
import 'package:flutter/services.dart';

class PageCache {
  static final Map<int, List<dynamic>> _cache = {};

  static Future<List<dynamic>> loadPage(int page) async {
    if (_cache.containsKey(page)) {
      return _cache[page]!;
    }

    final pageName = page.toString().padLeft(3, "0");

    final jsonString = await rootBundle.loadString(
      "assets/quran/pages/page-$pageName.json",
    );

    final jsonData = json.decode(jsonString);

    final lines = jsonData["lines"] ?? [];

    _cache[page] = lines;

    return lines;
  }

  static void clearCache() {
    _cache.clear();
  }
}