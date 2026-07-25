import 'package:flutter/material.dart';

import 'services/progress_service.dart';
import 'models/ayah_progress.dart';



class HafizMemoryPage extends StatefulWidget {

  const HafizMemoryPage({super.key});


  @override
  State<HafizMemoryPage> createState() =>
      _HafizMemoryPageState();

}



class _HafizMemoryPageState
    extends State<HafizMemoryPage> {


  final ProgressService progressService =
      ProgressService();


  final TextEditingController surahController =
      TextEditingController();


  final TextEditingController ayahController =
      TextEditingController();



  String status = "strong";




  Future<void> saveAyah() async {


    String ayahKey =
        "${surahController.text}_${ayahController.text}";



    await progressService.saveAyahProgress(

      AyahProgress(

        ayahKey:
        ayahKey,


        status:
        status,


        revisionCount:
        0,


        lastRevision:
        DateTime.now()
            .toString()
            .substring(0,10),


      ),

    );



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "✅ حافظ کی آیت محفوظ ہوگئی",
        ),

      ),

    );


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar:
      AppBar(

        title:
        const Text(
          "میرا حفظ شامل کریں",
        ),

        backgroundColor:
        Colors.green,

        centerTitle:
        true,

      ),



      body:
      Padding(

        padding:
        const EdgeInsets.all(20),



        child:
        Column(

          children: [


            TextField(

              controller:
              surahController,


              keyboardType:
              TextInputType.number,


              decoration:
              const InputDecoration(

                labelText:
                "سورۃ نمبر",

                border:
                OutlineInputBorder(),

              ),

            ),




            const SizedBox(
              height:15,
            ),




            TextField(

              controller:
              ayahController,


              keyboardType:
              TextInputType.number,


              decoration:
              const InputDecoration(

                labelText:
                "آیت نمبر",

                border:
                OutlineInputBorder(),

              ),

            ),




            const SizedBox(
              height:20,
            ),




            DropdownButtonFormField<String>(


              value:
              status,


              items: const [


                DropdownMenuItem(

                  value:
                  "strong",

                  child:
                  Text(
                    "🟢 مضبوط",
                  ),

                ),



                DropdownMenuItem(

                  value:
                  "medium",

                  child:
                  Text(
                    "🟡 دہرائی",
                  ),

                ),



                DropdownMenuItem(

                  value:
                  "weak",

                  child:
                  Text(
                    "🔴 کمزور",
                  ),

                ),


              ],



              onChanged:(value){


                setState((){

                  status =
                      value!;

                });


              },


              decoration:
              const InputDecoration(

                labelText:
                "حفظ کی حالت",

                border:
                OutlineInputBorder(),

              ),


            ),




            const SizedBox(
              height:30,
            ),




            SizedBox(

              width:
              double.infinity,


              height:
              55,


              child:
              ElevatedButton.icon(


                onPressed:
                saveAyah,


                icon:
                const Icon(
                  Icons.save,
                ),



                label:
                const Text(
                  "محفوظ کریں",
                ),


              ),

            ),



          ],

        ),

      ),


    );


  }


}