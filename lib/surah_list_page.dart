import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'quran_page.dart';

class SurahListPage extends StatefulWidget {
  const SurahListPage({super.key});

  @override
  State<SurahListPage> createState() => _SurahListPageState();
}

class _SurahListPageState extends State<SurahListPage> {
  final TextEditingController searchController = TextEditingController();

  List<dynamic> allSurahs = [];
  List<dynamic> filteredSurahs = [];
  List<dynamic> surahInfo = [];

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadSurahs();
  }

Future<void> loadSurahs() async {
  try {
    List<dynamic> temp = [];

    for (int i = 1; i <= 114; i++) {
      final String data = await rootBundle.loadString(
        'assets/quran/surah/surah_$i.json',
      );

      final surah = jsonDecode(data);

      temp.add({
        "id": i,
        "name": surah["name"],
        "verses": surah["count"],
      });
    }


    final infoData = await rootBundle.loadString(
      'assets/quran/surah_info.json',
    );

    surahInfo = jsonDecode(infoData);


    for (var surah in temp) {

      final info = surahInfo.firstWhere(
        (item) => item["id"] == surah["id"],
        orElse: () => null,
      );

      if (info != null) {
        surah["arabicName"] = info["arabicName"];
        surah["type"] = info["type"];
      }
    }


    allSurahs = temp;
    filteredSurahs = List.from(allSurahs);


    print("Total Surahs: ${allSurahs.length}");

    setState(() {
      isLoading = false;
    });


  } catch (e) {

    print("ERROR: $e");

    setState(() {
      isLoading = false;
      errorMessage = e.toString();
    });
  }
}
  void searchSurah(String value) {
    final query = value.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        filteredSurahs = List.from(allSurahs);
      } else {
        filteredSurahs = allSurahs.where((surah) {
          final name = (surah["name"] ?? surah["arabicName"] ?? surah["surah_name"] ?? "").toString().toLowerCase();
          final id = (surah["id"] ?? surah["number"] ?? "").toString().toLowerCase();
          final type = (surah["type"] ?? surah["revelationType"] ?? "").toString().toLowerCase();

          return name.contains(query) || id.contains(query) || type.contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String getSurahName(dynamic surah) {
  return (surah["arabicName"] ??
          surah["name"] ??
          "نام نہیں ملا")
      .toString();
}

  String getSurahId(dynamic surah) {
  return surah["id"].toString();
}

  String getSurahType(dynamic surah) {
    return (surah["type"] ?? surah["revelationType"] ?? "Unknown").toString();
  }

  String getSurahVerses(dynamic surah) {
    return (surah["verses"] ?? surah["ayahs"] ?? surah["numberOfAyahs"] ?? "?")
        .toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F8F3),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.green.shade800,
        title: const Text(
          "القرآن الكريم",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Error:\n$errorMessage",
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: TextField(
                        controller: searchController,
                        onChanged: searchSurah,
                        decoration: InputDecoration(
                          hintText: "سورۃ تلاش کریں...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredSurahs.length,
                        itemBuilder: (context, index) {
                          final surah = filteredSurahs[index];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              leading: CircleAvatar(
  radius: 28,
  backgroundColor: Colors.green.shade700,
  child: Text(
    getSurahId(surah),
    style: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
  ),
),
                              title: Text(
  getSurahName(surah),
  textAlign: TextAlign.right,
  style: const TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
  ),
),
                              subtitle: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade100,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      getSurahType(surah),
                                      style: TextStyle(
                                        color: Colors.green.shade900,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "${getSurahVerses(surah)} آیات",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.green,
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => QuranPage(
                                      surahNumber: int.tryParse(getSurahId(surah)) ?? 1,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}