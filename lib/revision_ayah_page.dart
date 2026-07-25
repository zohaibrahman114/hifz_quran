import 'package:flutter/material.dart';
import 'quran_data.dart';
import 'services/audio_service.dart';
import 'services/progress_service.dart';
import 'models/ayah_progress.dart';


class RevisionAyahPage extends StatefulWidget {

  final String ayahKey;
   final int index;
   final List<AyahProgress> allAyahs;

  const RevisionAyahPage({
    super.key,
    required this.ayahKey,
    required this.index,
    required this.allAyahs,
  });


  @override
  State<RevisionAyahPage> createState() =>
      _RevisionAyahPageState();

}



class _RevisionAyahPageState
    extends State<RevisionAyahPage> {


  final AudioService audioService =
      AudioService();


  final ProgressService progressService =
      ProgressService();


  Map<String,dynamic>? ayah;


  bool isRecording = false;

  String? recordedPath;

  int revisionCount = 0;

  String currentStatus = "medium";




  @override
  void initState() {

    super.initState();

    loadAyah();

  }




  Future<void> loadAyah() async {


    for(var item in quranData){

      String key =
          "${item["surah"]}_${item["ayah"]}";


      if(key == widget.ayahKey){

        ayah = item;

        break;

      }

    }


    final all =
        await progressService.getAllProgress();



    for(var item in all){

      if(item.ayahKey == widget.ayahKey){

        revisionCount =
            item.revisionCount;

        currentStatus =
            item.status;

      }

    }


    setState(() {});

  }





  Future<void> playAudio() async {

    if(ayah == null) return;


   await audioService.playAyahAudio(

  int.parse(
    ayah!["surah"].toString(),
  ),

  int.parse(
    ayah!["ayah"].toString(),
  ),

);

  }





  Future<void> startMyRecording() async {

    await audioService.startRecording();


    setState(() {

      isRecording = true;

    });

  }





  Future<void> stopMyRecording() async {


    final path =
        await audioService.stopRecording();


    setState(() {

      recordedPath = path;

      isRecording = false;

    });


  }





  Future<void> playMyRecording() async {


    if(recordedPath != null){

      await audioService.playRecordedAudio(
        recordedPath!,
      );

    }

  }






  Future<void> saveRevisionComplete() async {


    revisionCount++;


    await progressService.saveAyahProgress(

      AyahProgress(

        ayahKey:
        widget.ayahKey,


        status:
        currentStatus,


        revisionCount:
        revisionCount,


        lastRevision:
        DateTime.now()
            .toString()
            .substring(0,10),

      ),

    );



    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        content:
        Text(
          "✅ دہرائی مکمل\nکل دہرائیاں: $revisionCount",
        ),

      ),

    );


    setState(() {});


  }







  Future<void> updateStatus(
      String status) async {


    currentStatus = status;


    await progressService.saveAyahProgress(

      AyahProgress(

        ayahKey:
        widget.ayahKey,


        status:
        currentStatus,


        revisionCount:
        revisionCount,


        lastRevision:
        DateTime.now()
            .toString()
            .substring(0,10),

      ),

    );



    setState(() {});



  }







  @override
  Widget build(BuildContext context) {


    if(ayah == null){

      return const Scaffold(

        body:
        Center(

          child:
          CircularProgressIndicator(),

        ),

      );

    }




    return Scaffold(


      appBar:
      AppBar(

        title:
        const Text(
          "آیت کی دہرائی",
        ),

        backgroundColor:
        Colors.blue,

      ),




      body:
      SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(

          children: [



            Text(

              "سورۃ ${ayah!["surah"]}",

              style:
              const TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(
              height:10,
            ),



            Text(
              "آیت نمبر ${ayah!["ayah"]}",
            ),




            const SizedBox(
              height:25,
            ),




            Text(

              ayah!["text"],

              textAlign:
              TextAlign.center,


              style:
              const TextStyle(

                fontSize:30,

                height:2,

              ),

            ),




            const SizedBox(
              height:25,
            ),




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

            ),




            const SizedBox(
              height:15,
            ),




            ElevatedButton.icon(

              onPressed:
              isRecording
                  ? stopMyRecording
                  : startMyRecording,


              icon:
              Icon(

                isRecording
                    ? Icons.stop
                    : Icons.mic,

              ),


              label:
              Text(

                isRecording
                    ? "ریکارڈنگ بند کریں"
                    : "میری تلاوت ریکارڈ کریں",

              ),

            ),




            if(recordedPath != null)

              ElevatedButton.icon(

                onPressed:
                playMyRecording,


                icon:
                const Icon(
                  Icons.play_arrow,
                ),


                label:
                const Text(
                  "میری تلاوت سنیں",
                ),

              ),




            const SizedBox(
              height:25,
            ),




            Text(

              "موجودہ دہرائیاں: $revisionCount",

              style:
              const TextStyle(

                fontSize:18,

                fontWeight:
                FontWeight.bold,

              ),

            ),




            const SizedBox(
              height:15,
            ),




            ElevatedButton.icon(

              onPressed:
              saveRevisionComplete,


              icon:
              const Icon(
                Icons.check_circle,
              ),


              label:
              const Text(
                "دہرائی مکمل کریں",
              ),

              style:
              ElevatedButton.styleFrom(

                backgroundColor:
                Colors.green,

                foregroundColor:
                Colors.white,

              ),

            ),
const SizedBox(
  height:15,
),


ElevatedButton.icon(

  onPressed: (){


  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text("Button چل گیا"),
  ),
);


  if(widget.index + 1 < widget.allAyahs.length){
      final next =
          widget.allAyahs[widget.index + 1];


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          RevisionAyahPage(

            ayahKey:
            next.ayahKey,


            index:
            widget.index + 1,


            allAyahs:
            widget.allAyahs,

          ),

        ),

      );


    }


  },


  icon:
  const Icon(
    Icons.arrow_forward,
  ),


  label:
  const Text(
    "اگلی آیت",
  ),

),
            




            const SizedBox(
              height:25,
            ),




            const Text(

              "حفظ کی حالت",

              style:
              TextStyle(

                fontSize:18,

                fontWeight:
                FontWeight.bold,

              ),

            ),




            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceAround,


              children: [


                ElevatedButton(

                  onPressed:(){

                    updateStatus(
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

                    updateStatus(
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

                    updateStatus(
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


  }


}