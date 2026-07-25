import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quran_data.dart';

//import 'package:record/record.dart';
import 'services/audio_service.dart';
import 'services/progress_service.dart';
import 'models/ayah_progress.dart';

class LessonPage extends StatefulWidget {
  const LessonPage({super.key});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {

  final AudioService audioService = AudioService();
  final ProgressService progressService = ProgressService();

 // final AudioRecorder recorder = AudioRecorder();

  int currentAyah = 0;

  int repeatCount = 0;
  int targetRepeat = 5;

  bool isRecording = false;
  String? audioPath;


Future<void> playAudio() async {

  await audioService.playAyahAudio(
    1,
    currentAyah + 1,
  );

}
 Future<void> startRecording() async {

}

Future<void> stopRecording() async {

}

Future<void> playRecording() async {
  if (audioPath != null) {
    await audioService.playRecordedAudio(
      audioPath!,
    );
  }
}


  Future<void> saveLesson() async {

  final prefs = await SharedPreferences.getInstance();

  String ayahKey =
      "${quranData[currentAyah]["surah"]}_${quranData[currentAyah]["ayah"]}";


  List<String> completedAyahs =
      prefs.getStringList("completedAyahs") ?? [];


  if (!completedAyahs.contains(ayahKey)) {

    completedAyahs.add(ayahKey);

  }


  await prefs.setStringList(
    "completedAyahs",
    completedAyahs,
  );


  await prefs.setString(
    'todayLesson',
    'سبق ${quranData[currentAyah]["ayah"]} - ${quranData[currentAyah]["surah"]}',
  );



await progressService.saveAyahProgress(

  AyahProgress(

    ayahKey: ayahKey,

    status: "medium",

    revisionCount: 0,

    lastRevision:
    DateTime.now()
        .toString()
        .substring(0,10),

  ),

);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "✅ سبق محفوظ ہوگیا اور Progress update ہوگئی",
      ),
    ),
  );

}


  

  void nextAyah() {

    if (currentAyah < quranData.length - 1) {

      setState(() {

        currentAyah++;

        repeatCount = 0;

      });

    }

  }



  void previousAyah() {

    if (currentAyah > 0) {

      setState(() {

        currentAyah--;

        repeatCount = 0;

      });

    }

  }



@override
  Widget build(BuildContext context) {


    final ayah = quranData[currentAyah];


    return Scaffold(

      backgroundColor:
      const Color(0xffF5F7FA),


      appBar: AppBar(

        title:
        const Text(
          "📖 آج کا سبق",
        ),

        centerTitle:
        true,

        backgroundColor:
        Colors.green.shade700,

      ),



      body:

      Center(

        child:

        SingleChildScrollView(

          padding:
          const EdgeInsets.all(20),


          child:

          ConstrainedBox(

            constraints:
            const BoxConstraints(
              maxWidth: 900,
            ),


            child:

            Column(

              children: [



                Card(

                  elevation:
                  6,


                  shape:
                  RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(25),

                  ),


                  child:

                  Padding(

                    padding:
                    const EdgeInsets.all(25),


                    child:

                    Column(

                      children: [


                        const Icon(

                          Icons.menu_book,

                          color:
                          Colors.green,

                          size:
                          55,

                        ),



                        const SizedBox(
                          height:15,
                        ),



                        Text(

                          "سورۃ ${ayah["surah"]}",

                          style:
                          const TextStyle(

                            fontSize:28,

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

                            fontSize:18,

                            color:
                            Colors.grey,

                          ),

                        ),




                        const SizedBox(
                          height:25,
                        ),




                        Text(

                          ayah["text"],

                          textAlign:
                          TextAlign.center,


                          style:
                          const TextStyle(

                            fontSize:32,

                            height:2,

                          ),

                        ),




                        const SizedBox(
                          height:15,
                        ),




                        Text(

                          "صفحہ نمبر ${ayah["page"]}",

                          style:
                          const TextStyle(

                            color:
                            Colors.grey,

                            fontSize:16,

                          ),

                        ),



                      ],

                    ),

                  ),

                ),





                const SizedBox(
                  height:20,
                ),





                Card(

                  elevation:
                  5,


                  child:

                  Padding(

                    padding:
                    const EdgeInsets.all(20),


                    child:

                    Column(

                      children: [


                        const Text(

                          "🎧 قاری کی آواز",

                          style:
                          TextStyle(

                            fontSize:20,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),



                        const SizedBox(
                          height:15,
                        ),




                        SizedBox(

                          width:
                          double.infinity,


                          height:
                          55,


                          child:

                          ElevatedButton.icon(

                            onPressed:
                            playAudio,


                            icon:
                            const Icon(
                              Icons.play_arrow,
                            ),


                            label:
                            const Text(
                              "آیت سنیں",
                            ),


                            style:
                            ElevatedButton.styleFrom(

                              backgroundColor:
                              Colors.green,

                              foregroundColor:
                              Colors.white,

                            ),

                          ),

                        ),


                      ],

                    ),

                  ),

                ),





                const SizedBox(
                  height:20,
                ),





                Card(

                  elevation:
                  5,


                  child:

                  Padding(

                    padding:
                    const EdgeInsets.all(20),


                    child:

                    Column(

                      children: [



                        const Text(

                          "🔁 دہرائی",

                          style:
                          TextStyle(

                            fontSize:20,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),



                        const SizedBox(
                          height:10,
                        ),



                        Text(

                          "$repeatCount / $targetRepeat",

                          style:
                          const TextStyle(

                            fontSize:30,

                            color:
                            Colors.green,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),




                        Slider(

                          value:
                          repeatCount.toDouble(),

                          min:
                          0,

                          max:
                          targetRepeat.toDouble(),


                          divisions:
                          targetRepeat,


                          onChanged:(value){


                            setState((){

                              repeatCount =
                                  value.toInt();

                            });


                          },

                        ),




                      ],

                    ),

                  ),

                ),





                const SizedBox(
                  height:20,
                ),





                Card(

                  elevation:
                  5,


                  child:

                  Padding(

                    padding:
                    const EdgeInsets.all(20),


                    child:

                    Column(

                      children: [


                        const Text(

                          "🎤 میری تلاوت",

                          style:
                          TextStyle(

                            fontSize:20,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),



                        const SizedBox(
                          height:15,
                        ),




                        SizedBox(

                          width:
                          double.infinity,


                          height:
                          55,


                          child:

                          ElevatedButton.icon(

                            onPressed:

                            isRecording
                                ?
                            stopRecording
                                :
                            startRecording,


                            icon:
                            Icon(

                              isRecording
                                  ?
                              Icons.stop
                                  :
                              Icons.mic,

                            ),



                            label:

                            Text(

                              isRecording

                                  ?
                              "ریکارڈنگ بند کریں"

                                  :

                              "ریکارڈ شروع کریں",

                            ),

                            style:
                            ElevatedButton.styleFrom(

                              backgroundColor:
                              Colors.blue,

                              foregroundColor:
                              Colors.white,

                            ),

                          ),

                        ),





                        if(audioPath != null)

                          Padding(

                            padding:
                            const EdgeInsets.only(
                              top:10,
                            ),


                            child:

                            ElevatedButton.icon(

                              onPressed:
                              playRecording,


                              icon:
                              const Icon(
                                Icons.play_arrow,
                              ),


                              label:
                              const Text(
                                "میری تلاوت سنیں",
                              ),

                            ),

                          ),



                      ],

                    ),

                  ),

                ),





                const SizedBox(
                  height:20,
                ),





                Row(

                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,


                  children: [



                    ElevatedButton.icon(

                      onPressed:
                      previousAyah,


                      icon:
                      const Icon(
                        Icons.arrow_back,
                      ),


                      label:
                      const Text(
                        "پچھلی آیت",
                      ),

                    ),




                    ElevatedButton.icon(

                      onPressed:
                      nextAyah,


                      icon:
                      const Icon(
                        Icons.arrow_forward,
                      ),


                      label:
                      const Text(
                        "اگلی آیت",
                      ),

                    ),



                  ],

                ),





                const SizedBox(
                  height:25,
                ),





                SizedBox(

                  width:
                  double.infinity,


                  height:
                  60,


                  child:

                  ElevatedButton.icon(


                    onPressed:
                    saveLesson,


                    icon:
                    const Icon(
                      Icons.check_circle,
                    ),


                    label:
                    const Text(

                      "سبق مکمل کریں",

                      style:
                      TextStyle(

                        fontSize:18,

                      ),

                    ),


                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.green.shade800,

                      foregroundColor:
                      Colors.white,

                    ),


                  ),

                ),



              ],

            ),

          ),

        ),

      ),


    );


  }

}