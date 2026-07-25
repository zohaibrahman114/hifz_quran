import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class QuranPage extends StatefulWidget {
  final int surahNumber;

  const QuranPage({
    super.key,
    required this.surahNumber,
  });

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  String surahName = "";
  List verses = [];

  @override
  void initState() {
    super.initState();
    loadQuran();
  }

  Future<void> loadQuran() async {
    String data =
        await rootBundle.loadString('assets/quran/surah/surah_${widget.surahNumber}.json');

    final jsonData = json.decode(data);

    setState(() {
      surahName = jsonData["name"];
      verses = jsonData["verse"].values.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: const Color(0xffF9F3E7),

      appBar: AppBar(
        backgroundColor: const Color(0xff1F7A4D),
        title: Text(
          surahName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: verses.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: RichText(
                  textAlign: TextAlign.justify,
                  text: TextSpan(
                    children: List.generate(
                      verses.length,
                      (index) => TextSpan(
                        text:
                            "${verses[index]}  ۝${index + 1}  ",
                        style: const TextStyle(
                          fontSize: 32,
                          color: Colors.black87,
                          height: 2.0,
                          fontFamily: "QCF",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}