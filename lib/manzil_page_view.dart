import 'package:flutter/material.dart';

import 'quran_data.dart';
import 'services/audio_service.dart';
import 'services/progress_service.dart';



class ManzilPageView extends StatefulWidget {


  final int pageNumber;



  const ManzilPageView({

    super.key,

    required this.pageNumber,

  });



  @override
  State<ManzilPageView> createState() =>
      _ManzilPageViewState();


}




class _ManzilPageViewState
    extends State<ManzilPageView> {



  final AudioService audioService =
      AudioService();



  final ProgressService progressService =
      ProgressService();







  Future<void> completePage(
      List ayahs) async {



    for(final ayah in ayahs){


      await progressService.increaseRevision(

        "${ayah["surah"]}_${ayah["ayah"]}",

      );


    }



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "✅ صفحہ مکمل ہوگیا",
        ),

      ),

    );


  }






  @override
  Widget build(BuildContext context) {



    final ayahs =
        quranData.where((ayah){


      return ayah["page"] ==
          widget.pageNumber;


    }).toList();





    return Scaffold(



      appBar:
      AppBar(


        title:
        Text(
          "صفحہ ${widget.pageNumber}",
        ),


        backgroundColor:
        Colors.teal,


      ),






      body:


      ayahs.isEmpty



          ?


      const Center(

        child:
        Text(
          "اس صفحے کی آیات موجود نہیں",
        ),

      )



          :



      Column(


        children: [





          Padding(

            padding:
            const EdgeInsets.all(10),


            child:
            ElevatedButton.icon(


              onPressed: () async {


                await completePage(
                  ayahs,
                );


              },


              icon:
              const Icon(
                Icons.check_circle,
              ),



              label:
              const Text(
                "صفحہ مکمل کریں",
              ),



            ),

          ),






          Expanded(


            child:

            ListView.builder(



              padding:
              const EdgeInsets.all(15),



              itemCount:
              ayahs.length,




              itemBuilder:
                  (context,index){



                final ayah =
                ayahs[index];




                return Card(



                  elevation:
                  4,



                  margin:
                  const EdgeInsets.only(
                    bottom:12,
                  ),




                  child:
                  Padding(



                    padding:
                    const EdgeInsets.all(15),




                    child:
                    Column(



                      children: [




                        Text(



                          "سورۃ ${ayah["surah"]} آیت ${ayah["ayah"]}",



                          style:
                          const TextStyle(



                            fontWeight:
                            FontWeight.bold,



                          ),



                        ),





                        const SizedBox(
                          height:10,
                        ),





                        Text(



                          ayah["text"],



                          textAlign:
                          TextAlign.center,



                          style:
                          const TextStyle(



                            fontSize:26,

                            height:2,



                          ),



                        ),





                        const SizedBox(
                          height:10,
                        ),






                        ElevatedButton.icon(



                          onPressed: () async {



                            await audioService.playAyahAudio(



                              int.parse(
                                ayah["surah"]
                                    .toString(),
                              ),




                              int.parse(
                                ayah["ayah"]
                                    .toString(),
                              ),



                            );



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