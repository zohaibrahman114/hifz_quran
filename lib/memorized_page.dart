import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quran_data.dart';
import 'services/audio_service.dart';
import 'services/progress_service.dart';
import 'models/ayah_progress.dart';


class MemorizedPage extends StatefulWidget {

  const MemorizedPage({super.key});

  @override
  State<MemorizedPage> createState() => _MemorizedPageState();

}


class _MemorizedPageState extends State<MemorizedPage> {


  List<String> completedAyahs = [];


  final AudioService audioService = AudioService();

  final ProgressService progressService =
      ProgressService();



  @override
  void initState() {

    super.initState();

    loadMemorized();

  }



  Future<void> loadMemorized() async {


    final prefs =
        await SharedPreferences.getInstance();


    setState(() {


      completedAyahs =
          prefs.getStringList(
              "completedAyahs") ?? [];


    });


  }



  Future<void> playAyahAudio(
      Map<String, dynamic> ayah) async {


    await audioService.playAyahAudio(
      1,
      ayah["ayah"],
    );


  }



  Future<void> saveStatus(
      Map<String, dynamic> ayah,
      String status) async {


    String key =
        "${ayah["surah"]}_${ayah["ayah"]}";


    final progress = AyahProgress(

      ayahKey: key,

      status: status,

      revisionCount: 0,

      lastRevision:
      DateTime.now()
          .toString()
          .substring(0,10),

    );


    await progressService
        .saveAyahProgress(progress);



    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        content: Text(
          "حالت محفوظ ہوگئی: $status",
        ),

      ),

    );


  }





  @override
  Widget build(BuildContext context) {


    List<Map<String, dynamic>> memorized =
        quranData.where((ayah) {


      String key =
          "${ayah["surah"]}_${ayah["ayah"]}";


      return completedAyahs.contains(key);


    }).toList();




    return Scaffold(


      appBar: AppBar(

        title:
        const Text(
          "میری محفوظ آیات",
        ),

        centerTitle: true,

        backgroundColor:
        Colors.green,

      ),




      body: memorized.isEmpty


          ? const Center(

        child: Text(
          "ابھی کوئی آیت محفوظ نہیں ہوئی",
          style:
          TextStyle(
            fontSize: 18,
          ),
        ),

      )



          : ListView.builder(


        padding:
        const EdgeInsets.all(15),



        itemCount:
        memorized.length,



        itemBuilder:
            (context,index){



          final ayah =
          memorized[index];



          return Card(


            elevation: 5,


            margin:
            const EdgeInsets.only(
              bottom: 15,
            ),



            child:
            Padding(


              padding:
              const EdgeInsets.all(15),



              child:
              Column(


                crossAxisAlignment:
                CrossAxisAlignment.stretch,



                children: [



                  Text(

                    "سورۃ ${ayah["surah"]}",

                    style:
                    const TextStyle(

                      fontSize:20,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),



                  const SizedBox(
                    height:8,
                  ),



                  Text(

                    "آیت نمبر ${ayah["ayah"]}",

                    style:
                    const TextStyle(
                      color:
                      Colors.grey,
                    ),

                  ),



                  const SizedBox(
                    height:15,
                  ),



                  Text(

                    ayah["text"],

                    textAlign:
                    TextAlign.center,


                    style:
                    const TextStyle(

                      fontSize:22,

                      height:2,

                    ),

                  ),




                  const SizedBox(
                    height:15,
                  ),




                  ElevatedButton.icon(


                    onPressed:(){

                      playAyahAudio(ayah);

                    },


                    icon:
                    const Icon(
                      Icons.play_arrow,
                    ),


                    label:
                    const Text(
                      "آیت سنیں",
                    ),


                  ),




                  const SizedBox(
                    height:15,
                  ),



                  const Text(

                    "حفظ کی حالت",

                    textAlign:
                    TextAlign.center,


                    style:
                    TextStyle(

                      fontSize:18,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),



                  const SizedBox(
                    height:10,
                  ),



                  Row(


                    mainAxisAlignment:
                    MainAxisAlignment.spaceAround,


                    children: [



                      ElevatedButton(

                        onPressed:(){

                          saveStatus(
                            ayah,
                            "strong",
                          );

                        },


                        child:
                        const Text(
                          "🟢 مضبوط",
                        ),

                      ),




                      ElevatedButton(

                        onPressed:(){

                          saveStatus(
                            ayah,
                            "medium",
                          );

                        },


                        child:
                        const Text(
                          "🟡 دہرائی",
                        ),

                      ),




                      ElevatedButton(

                        onPressed:(){

                          saveStatus(
                            ayah,
                            "weak",
                          );

                        },


                        child:
                        const Text(
                          "🔴 کمزور",
                        ),

                      ),


                    ],

                  ),



                ],

              ),

            ),


          );



        },


      ),


    );


  }


}