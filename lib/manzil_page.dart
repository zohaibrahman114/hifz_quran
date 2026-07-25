import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'manzil_page_view.dart';


class ManzilPage extends StatefulWidget {

  const ManzilPage({super.key});


  @override
  State<ManzilPage> createState() =>
      _ManzilPageState();

}



class _ManzilPageState extends State<ManzilPage> {


  final TextEditingController fromPageController =
      TextEditingController();


  final TextEditingController toPageController =
      TextEditingController();



  int totalPages = 0;


  List<bool> completedPages = [];



  @override
  void initState() {

    super.initState();

    loadManzil();

  }





  Future<void> loadManzil() async {


  final prefs =
      await SharedPreferences.getInstance();


  fromPageController.text =
      prefs.getString("manzilFrom") ?? "";


  toPageController.text =
      prefs.getString("manzilTo") ?? "";



  calculatePages();



  final savedPages =
      prefs.getStringList("completedPages");



  if(savedPages != null){

    setState((){

      completedPages =
          savedPages
              .map((e)=> e == "true")
              .toList();

    });

  }


  setState(() {});

}




  void calculatePages() {


    int from =
        int.tryParse(
          fromPageController.text,
        ) ?? 0;


    int to =
        int.tryParse(
          toPageController.text,
        ) ?? 0;



    if(from > 0 && to >= from){


      totalPages =
          (to - from) + 1;



      if(completedPages.length != totalPages){

        completedPages =
            List.generate(
              totalPages,
              (index)=>false,
            );

      }


    } else {


      totalPages = 0;

      completedPages = [];


    }



  }






  Future<void> saveManzil() async {


    final prefs =
        await SharedPreferences.getInstance();


    await prefs.setString(
      "manzilFrom",
      fromPageController.text,
    );
    await prefs.setStringList(
  "completedPages",
  completedPages
      .map((e) => e.toString())
      .toList(),
);


    await prefs.setString(
      "manzilTo",
      toPageController.text,
    );



    setState(() {

      calculatePages();

    });



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "✅ منزل محفوظ ہوگئی",
        ),

      ),

    );


  }






  int completedCount(){

    return completedPages
        .where((e)=>e)
        .length;

  }






  @override
  Widget build(BuildContext context) {


    double progress =
        totalPages == 0
            ? 0
            : completedCount() / totalPages;



    return Scaffold(


      appBar:
      AppBar(

        title:
        const Text(
          "میری منزل",
        ),

        backgroundColor:
        Colors.teal,

        centerTitle:
        true,

      ),




      body:
      SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),



        child:
        Column(


          children: [



            TextField(

              controller:
              fromPageController,


              keyboardType:
              TextInputType.number,


              onChanged:(v){

                setState(() {

                  calculatePages();

                });

              },


              decoration:
              const InputDecoration(

                labelText:
                "شروع صفحہ",

                border:
                OutlineInputBorder(),

              ),

            ),



            const SizedBox(
              height:15,
            ),



            TextField(

              controller:
              toPageController,


              keyboardType:
              TextInputType.number,


              onChanged:(v){

                setState(() {

                  calculatePages();

                });

              },


              decoration:
              const InputDecoration(

                labelText:
                "آخری صفحہ",

                border:
                OutlineInputBorder(),

              ),

            ),




            const SizedBox(
              height:20,
            ),




            ElevatedButton.icon(

              onPressed:
              saveManzil,


              icon:
              const Icon(
                Icons.save,
              ),


              label:
              const Text(
                "منزل محفوظ کریں",
              ),

            ),




            const SizedBox(
              height:25,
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

                      "آج کی منزل",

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

                      "$totalPages صفحات",

                      style:
                      const TextStyle(

                        fontSize:30,

                        color:
                        Colors.teal,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),



                    const SizedBox(
                      height:15,
                    ),



                    LinearProgressIndicator(

                      value:
                      progress,


                    ),



                    const SizedBox(
                      height:10,
                    ),



                    Text(

                      "${completedCount()} / $totalPages مکمل",

                    ),


                  ],

                ),

              ),

            ),





            const SizedBox(
              height:20,
            ),




ListView.builder(

  shrinkWrap:
  true,


  physics:
  const NeverScrollableScrollPhysics(),


  itemCount:
  totalPages,


  itemBuilder:
  (context,index){


    final pageNumber =
        int.parse(
          fromPageController.text.isEmpty
              ? "0"
              : fromPageController.text,
        ) + index;



    return Card(

      elevation:
      3,


      margin:
      const EdgeInsets.only(
        bottom:10,
      ),



      child:
      Column(

        children: [



          CheckboxListTile(

            value:
            completedPages[index],



            title:
            Text(

              "صفحہ نمبر $pageNumber",

              style:
              const TextStyle(

                fontWeight:
                FontWeight.bold,

              ),

            ),



            onChanged:(value) async {


              setState((){

                completedPages[index] =
                    value ?? false;

              });



              final prefs =
                  await SharedPreferences.getInstance();



              await prefs.setStringList(

                "completedPages",

                completedPages
                    .map(
                      (e)=>e.toString(),
                    )
                    .toList(),

              );


            },

          ),




          Padding(

            padding:
            const EdgeInsets.only(
              bottom:10,
            ),


            child:

            ElevatedButton.icon(

              onPressed:(){


                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
                    ManzilPageView(

                      pageNumber:
                      pageNumber,

                    ),

                  ),

                );


              },


              icon:
              const Icon(
                Icons.menu_book,
              ),


              label:
              const Text(
                "صفحہ کھولیں",
              ),


            ),

          ),



        ],

      ),

    );


  },

),



          ],


        ),

      ),


    );


  }


}