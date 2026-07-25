import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PagesPage extends StatefulWidget {
  const PagesPage({super.key});

  @override
  State<PagesPage> createState() => _PagesPageState();
}

class _PagesPageState extends State<PagesPage> {
  List<bool> completedPages = List.generate(604, (index) => false);

  final TextEditingController searchController = TextEditingController();
  String searchText = "";

  @override
  void initState() {
    super.initState();
    loadPages();
  }

  Future<void> loadPages() async {
    final prefs = await SharedPreferences.getInstance();

    List<String>? pages = prefs.getStringList('completedPages');

    if (pages != null && pages.length == 604) {
      setState(() {
        completedPages = pages.map((e) => e == 'true').toList();
      });
    }
  }

  Future<void> savePages() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      'completedPages',
      completedPages.map((e) => e.toString()).toList(),
    );

    await prefs.setInt(
      'totalPages',
      completedPages.where((e) => e).length,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "قرآن کے صفحات (${completedPages.where((e) => e).length}/604)",
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "صفحہ نمبر تلاش کریں",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: 604,
              itemBuilder: (context, index) {
                String pageNumber = "${index + 1}";

                if (searchText.isNotEmpty &&
                    !pageNumber.contains(searchText)) {
                  return const SizedBox.shrink();
                }

                return CheckboxListTile(
                  title: Text(
                    "صفحہ ${index + 1}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  value: completedPages[index],
                  activeColor: Colors.green,
                  onChanged: (value) async {
                    setState(() {
                      completedPages[index] = value ?? false;
                    });

                    await savePages();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}