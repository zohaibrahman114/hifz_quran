import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {

  int completedAyahs = 0;
  int revisionPages = 0;


  @override
  void initState() {
    super.initState();
    loadProgress();
  }


  Future<void> loadProgress() async {

    final prefs = await SharedPreferences.getInstance();


    List<String> ayahs =
        prefs.getStringList("completedAyahs") ?? [];


    setState(() {

      completedAyahs = ayahs.length;

      revisionPages =
          prefs.getInt('revisionPages') ?? 0;

    });

  }



  @override
  Widget build(BuildContext context) {


    double percent =
        (completedAyahs / 6236) * 100;


    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "میری پیش رفت",
        ),

        backgroundColor: Colors.green,

        centerTitle: true,

      ),



      body: Padding(

        padding: const EdgeInsets.all(20),


        child: Column(

          children: [



            Card(

              elevation: 4,

              child: ListTile(

                leading: const Icon(
                  Icons.menu_book,
                  color: Colors.green,
                ),

                title: const Text(
                  "کل یاد شدہ آیات",
                ),

                trailing: Text(
                  "$completedAyahs",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ),

            ),



            const SizedBox(height: 10),



            Card(

              elevation: 4,

              child: ListTile(

                leading: const Icon(
                  Icons.repeat,
                  color: Colors.blue,
                ),

                title: const Text(
                  "آج کی دہرائی",
                ),

                trailing: Text(
                  "$revisionPages صفحات",
                ),

              ),

            ),



            const SizedBox(height: 10),



            Card(

              elevation: 4,

              child: ListTile(

                leading: const Icon(
                  Icons.emoji_events,
                  color: Colors.orange,
                ),

                title: const Text(
                  "مجموعی پیش رفت",
                ),

                trailing: Text(
                  "${percent.toStringAsFixed(2)}%",
                ),

              ),

            ),



            const SizedBox(height: 25),



            ClipRRect(

              borderRadius:
              BorderRadius.circular(10),


              child: LinearProgressIndicator(

                value:
                completedAyahs / 6236,

                minHeight: 12,

                backgroundColor:
                Colors.grey.shade300,

                color:
                Colors.green,

              ),

            ),



            const SizedBox(height: 15),



            Text(

              "${percent.toStringAsFixed(2)}% مکمل",

              style: const TextStyle(

                fontSize: 20,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(height: 35),



            SizedBox(

              height: 170,

              width: 170,


              child: Stack(

                alignment:
                Alignment.center,


                children: [


                  CircularProgressIndicator(

                    value:
                    completedAyahs / 6236,

                    strokeWidth: 12,

                    backgroundColor:
                    Colors.grey.shade300,

                    color:
                    Colors.green,

                  ),



                  Column(

                    mainAxisAlignment:
                    MainAxisAlignment.center,


                    children: [


                      Text(

                        "${percent.toStringAsFixed(1)}%",

                        style: const TextStyle(

                          fontSize: 28,

                          fontWeight:
                          FontWeight.bold,

                          color:
                          Colors.green,

                        ),

                      ),


                      const Text(
                        "مکمل",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),


                    ],

                  ),


                ],

              ),

            ),



          ],

        ),

      ),

    );

  }

}