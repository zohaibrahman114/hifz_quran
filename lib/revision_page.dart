import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/progress_service.dart';
import 'models/ayah_progress.dart';
import 'revision_ayah_page.dart';

class RevisionPage extends StatefulWidget {
  const RevisionPage({super.key});

  @override
  State<RevisionPage> createState() =>
      _RevisionPageState();
}



class _RevisionPageState extends State<RevisionPage> {


  final TextEditingController fromPageController =
      TextEditingController();


  final TextEditingController toPageController =
      TextEditingController();


  final TextEditingController notesController =
      TextEditingController();



  int totalPages = 0;


  List<AyahProgress> weakAyahs = [];


  final ProgressService progressService =
      ProgressService();



  @override
  void initState() {

    super.initState();

    loadRevision();

    loadWeakAyahs();

  }




  Future<void> loadRevision() async {


    final prefs =
        await SharedPreferences.getInstance();


    setState(() {


      fromPageController.text =
          prefs.getString("fromPage") ?? "";


      toPageController.text =
          prefs.getString("toPage") ?? "";


      notesController.text =
          prefs.getString("revisionNotes") ?? "";


      calculatePages();


    });


  }




  Future<void> loadWeakAyahs() async {


    final data =
        await progressService.getWeakAyahs();


    setState(() {

      weakAyahs = data;

    });


  }





  void calculatePages() {


    int from =
        int.tryParse(
            fromPageController.text) ?? 0;


    int to =
        int.tryParse(
            toPageController.text) ?? 0;



    if (from > 0 && to >= from) {


      totalPages =
          (to - from) + 1;


    } else {


      totalPages = 0;


    }


  }





  Future<void> saveRevision() async {


    final prefs =
        await SharedPreferences.getInstance();



    await prefs.setString(
      "fromPage",
      fromPageController.text,
    );


    await prefs.setString(
      "toPage",
      toPageController.text,
    );


    await prefs.setString(
      "revisionNotes",
      notesController.text,
    );



    await prefs.setString(
      "todayRevision",
      "${fromPageController.text} سے ${toPageController.text} صفحات",
    );



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content:
        Text(
          "✅ دہرائی محفوظ ہو گئی",
        ),
      ),

    );


  }




  Widget buildField(
      TextEditingController controller,
      String label,
      IconData icon,
      ) {


    return Padding(

      padding:
      const EdgeInsets.only(
        bottom: 15,
      ),


      child: TextField(

        controller: controller,


        keyboardType:
        TextInputType.number,


        onChanged: (value){

          setState(() {

            calculatePages();

          });

        },


        decoration:
        InputDecoration(

          labelText:
          label,


          prefixIcon:
          Icon(
            icon,
            color:
            Colors.blue,
          ),


          border:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              15,
            ),

          ),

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
          "آج کی دہرائی",
        ),

        backgroundColor:
        Colors.blue,

        centerTitle:
        true,

      ),



      body:
      SingleChildScrollView(


        padding:
        const EdgeInsets.all(
          20,
        ),



        child:
        Column(


          children: [



            Card(

              elevation:
              5,


              child:
              Padding(

                padding:
                const EdgeInsets.all(
                  15,
                ),


                child:
                Column(

                  children: [


                    const Text(

                      "🔴 کمزور آیات",

                      style:
                      TextStyle(

                        fontSize:
                        20,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),



                    const SizedBox(
                      height: 10,
                    ),



                    weakAyahs.isEmpty


                        ? const Text(
                      "کوئی کمزور آیت موجود نہیں",
                    )


                        : Column(

                      children:

                      weakAyahs.map(

                            (ayah)=> ListTile(

  leading: const Icon(
    Icons.warning,
    color: Colors.red,
  ),

  title: Text(
    ayah.ayahKey,
  ),

  subtitle: Text(
    "دہرائی: ${ayah.revisionCount}",
  ),

  trailing: const Icon(
    Icons.arrow_forward_ios,
  ),

  onTap: () {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RevisionAyahPage(

  ayahKey:
  ayah.ayahKey,

  index:
  weakAyahs.indexOf(ayah),

  allAyahs:
  weakAyahs,

)
      ),
    );

  },

),

                      ).toList(),

                    ),


                  ],

                ),

              ),

            ),




            const SizedBox(
              height: 20,
            ),



            buildField(
              fromPageController,
              "شروع صفحہ",
              Icons.first_page,
            ),



            buildField(
              toPageController,
              "آخری صفحہ",
              Icons.last_page,
            ),




            TextField(

              controller:
              notesController,


              maxLines:
              4,


              decoration:
              InputDecoration(

                labelText:
                "نوٹس",


                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(
                    15,
                  ),

                ),

              ),

            ),




            const SizedBox(
              height: 20,
            ),




            Card(

              elevation:
              5,


              child:
              Padding(

                padding:
                const EdgeInsets.all(
                  20,
                ),


                child:
                Column(

                  children: [


                    const Text(
                      "کل دہرائے گئے صفحات",
                    ),


                    const SizedBox(
                      height: 10,
                    ),


                    Text(

                      "$totalPages صفحات",

                      style:
                      const TextStyle(

                        fontSize:
                        30,

                        color:
                        Colors.blue,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),


                  ],

                ),

              ),

            ),





            const SizedBox(
              height: 25,
            ),




            SizedBox(

              width:
              double.infinity,


              height:
              55,


              child:
              ElevatedButton.icon(


                onPressed:
                saveRevision,


                icon:
                const Icon(
                  Icons.save,
                ),


                label:
                const Text(
                  "دہرائی محفوظ کریں",
                  style:
                  TextStyle(
                    fontSize:
                    18,
                  ),
                ),


              ),

            ),


          ],

        ),


      ),


    );


  }


}