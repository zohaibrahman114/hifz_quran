import 'package:flutter/material.dart';
import 'page_view_page.dart';

class PagesListPage extends StatefulWidget {
  const PagesListPage({super.key});

  @override
  State<PagesListPage> createState() => _PagesListPageState();
}

class _PagesListPageState extends State<PagesListPage> {
  final TextEditingController searchController = TextEditingController();

  List<int> pages =
      List.generate(604, (index) => index + 1);

  List<int> filteredPages =
      List.generate(604, (index) => index + 1);

  void searchPage(String value) {
    if (value.isEmpty) {
      setState(() {
        filteredPages = List.from(pages);
      });
      return;
    }

    setState(() {
      filteredPages = pages
          .where((p) => p.toString().contains(value))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F2),
      appBar: AppBar(
        backgroundColor: Colors.green.shade800,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "صفحاتِ قرآن",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              controller: searchController,
              keyboardType: TextInputType.number,
              onChanged: searchPage,
              decoration: InputDecoration(
                hintText: "صفحہ نمبر تلاش کریں",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics:
                  const BouncingScrollPhysics(),
              itemCount: filteredPages.length,
              itemBuilder: (context, index) {
                final page = filteredPages[index];

                return InkWell(
                  borderRadius:
                      BorderRadius.circular(22),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PageViewPage(
                          pageNumber: page,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8),
                    padding:
                        const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade900,
                          Colors.green.shade700,
                        ],
                      ),
                      borderRadius:
                          BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset:
                              const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(
                                    30),
                          ),
                          child: Center(
                            child: Text(
                              page
                                  .toString()
                                  .padLeft(
                                      3, '0'),
                              style: TextStyle(
                                color: Colors
                                    .green.shade900,
                                fontWeight:
                                    FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .end,
                            children: [
                              Text(
                                "صفحہ قرآن",
                                style: TextStyle(
                                  color:
                                      Colors.white,
                                  fontSize: 22,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "مدینہ مصحف",
                                style: TextStyle(
                                  color:
                                      Colors.white70,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        )
                      ],
                    ),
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