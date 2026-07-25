import 'services/smart_revision_service.dart';
import 'package:flutter/material.dart';
import 'models/ayah_progress.dart';
import 'revision_ayah_page.dart';



class TodayRevisionPage extends StatefulWidget {

  const TodayRevisionPage({super.key});


  @override
  State<TodayRevisionPage> createState() =>
      _TodayRevisionPageState();

}



class _TodayRevisionPageState
    extends State<TodayRevisionPage> {


  final SmartRevisionService engine =
      SmartRevisionService();


  List<AyahProgress> ayahs = [];
int completedToday = 0;


  @override
void initState() {

  super.initState();

  loadRevision();

}


Future<void> loadRevision() async {


  final data =
      await engine.getSmartRevisionList();


  print("SMART LIST = ${data.length}");


  setState(() {

  ayahs = data;


  completedToday =
      data.where((e){

        return e.lastRevision ==
            DateTime.now()
            .toString()
            .substring(0,10);

      }).length;


});

}





  Color statusColor(String status) {


    if(status == "weak"){

      return Colors.red;

    }


    if(status == "medium"){

      return Colors.orange;

    }


    return Colors.green;


  }





  String statusText(String status) {


    if(status == "weak"){

      return "🔴 کمزور";

    }


    if(status == "medium"){

      return "🟡 دہرائی";

    }


    return "🟢 مضبوط";


  }





  @override
  Widget build(BuildContext context) {


    int weak =
        ayahs.where(
          (e)=>e.status=="weak",
    ).length;


    int medium =
        ayahs.where(
          (e)=>e.status=="medium",
    ).length;



    return Scaffold(


     appBar:
AppBar(

  title:
  const Text(
    "🔁 آج کی دہرائی",
  ),

  backgroundColor:
  Colors.blue,

  centerTitle:
  true,


  actions: [

    IconButton(

      icon:
      const Icon(
        Icons.refresh,
      ),


      onPressed:(){

        loadRevision();

      },

    ),

  ],

),




      body:
      SingleChildScrollView(


        child:
        Padding(

          padding:
          const EdgeInsets.all(15),



          child:
          Column(

            children: [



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

                        "آج کی Revision",

                        style:
                        TextStyle(

                          fontSize:22,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      const SizedBox(
                        height:15,
                      ),



                      Text(
                        "کل آیات: ${ayahs.length}",
                      ),


                      Text(
                        "🔴 کمزور: $weak",
                      ),


                      Text(
                        "🟡 دہرائی: $medium",
                      ),


                    ],

                  ),

                ),

              ),




              const SizedBox(
                height:20,
              ),




              ayahs.isEmpty


                  ? const Text(

                "آج کے لیے کوئی دہرائی موجود نہیں",

                style:
                TextStyle(
                  fontSize:18,
                ),

              )



                  :

              ListView.builder(

                shrinkWrap:
                true,


                physics:
                const NeverScrollableScrollPhysics(),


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
                    ListTile(



                      leading:
                      CircleAvatar(

                        backgroundColor:
                        statusColor(
                          ayah.status,
                        ),


                        child:
                        const Icon(

                          Icons.repeat,

                          color:
                          Colors.white,

                        ),

                      ),



                      title:
                      Text(

                        ayah.ayahKey,

                        style:
                        const TextStyle(

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      subtitle:
                      Text(

                        "${statusText(ayah.status)}\nدہرائی: ${ayah.revisionCount}",

                      ),



                      trailing:
                      const Icon(
                        Icons.arrow_forward_ios,
                      ),



                      onTap:(){


                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                           RevisionAyahPage(

  ayahKey:
  ayah.ayahKey,

  index:
  index,
allAyahs:
ayahs,
),

                          ),

                        );


                      },


                    ),

                  );


                },


              ),



            ],

          ),

        ),

      ),


    );


  }


}