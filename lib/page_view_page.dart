import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages_list_page.dart';
import 'utils/page_cache.dart';
import 'utils/page_cache.dart';
import 'widgets/quran_line.dart';
import 'widgets/surah_header.dart';
import 'widgets/basmala.dart';
import 'widgets/quran_page_card.dart';
import 'widgets/quran_page_card.dart';
import 'core/constants.dart';
import 'core/app_colors.dart';

class PageViewPage extends StatefulWidget {
  final int pageNumber;

  const PageViewPage({
    super.key,
    required this.pageNumber,
  });

  @override
  State<PageViewPage> createState() => _PageViewPageState();
}

class _PageViewPageState extends State<PageViewPage> {

  late PageController _pageController;

  List<dynamic> lines = [];

  bool isLoading = true;

  int currentPage = 1;

  @override
  void initState() {
    super.initState();

    currentPage = widget.pageNumber;

    _pageController = PageController(
  initialPage: currentPage - 1,
  keepPage: true,
);

    _loadPage(currentPage);
  }
void openPage(int page) {
  if (page < 1 || page > AppConstants.totalPages)

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => PageViewPage(pageNumber: page),
    ),
  );
}
  Future<void> _loadPage(int page) async {
  setState(() {
    isLoading = true;
  });

  try {
    final pageLines = await PageCache.loadPage(page);

    setState(() {
      lines = pageLines;
      currentPage = page;
      isLoading = false;
    });
  } catch (e) {
    debugPrint(e.toString());

    setState(() {
      lines = [];
      isLoading = false;
    });
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: Colors.green.shade800,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "صفحہ $currentPage",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: PageView.builder(
        controller: _pageController,
        reverse: true,
       itemCount: AppConstants.totalPages,

        onPageChanged: (index) {
          _loadPage(index + 1);
        },

        itemBuilder: (context, pageIndex) {

          if (isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(12),

            child: Card(
          color: AppColors.card,
              elevation: 5,

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(18),
              ),

              child: ListView.builder(
                padding: const EdgeInsets.all(18),
                itemCount: lines.length,

                itemBuilder: (context, index) {

                  final line = lines[index];

                  final type =
                      (line["type"] ?? "")
                          .toString();
                          // سورۃ ہیڈر
                  if (type == "surah-header") {
  return SurahHeader(
    title: (line["text"] ?? "").toString(),
  );
}

                  // بسم اللہ
                  if (type == "basmala") {
  return const Basmala();
}

                  if (line["text"] == null) {
                    return const SizedBox();
                  }

                 return QuranLine(
  line: line,
  pageNumber: currentPage,
);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}