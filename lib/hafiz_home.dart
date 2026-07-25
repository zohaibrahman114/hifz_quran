import 'package:flutter/material.dart';
import 'services/progress_service.dart';
import 'models/ayah_progress.dart';
import 'revision_page.dart';
import 'progress_page.dart';
import 'memorized_page.dart';
import 'manzil_page.dart';
import 'daily_plan_page.dart';
import 'quran_page.dart';

import 'hafiz_import_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'surah_list_page.dart';


class HafizHome extends StatefulWidget {

  const HafizHome({super.key});

  @override
  State<HafizHome> createState() =>
      _HafizHomeState();

}



class _HafizHomeState extends State<HafizHome> {


  final ProgressService progressService =
      ProgressService();


  int weakCount = 0;

  int strongCount = 0;

  int revisionCount = 0;

  int manzilTotal = 0;
  int manzilCompleted = 0;



  @override
  void initState() {

    super.initState();

    loadDashboard();

  }
  @override
void didChangeDependencies() {

  super.didChangeDependencies();

  loadDashboard();

}




  Future<void> loadDashboard() async {


    final all =
        await progressService.getAllProgress();



    final weak =
        all.where(
          (item) => item.status == "weak",
    ).length;



    final strong =
        all.where(
          (item) => item.status == "strong",
    ).length;



    int revisions = 0;


    for (AyahProgress item in all) {

      revisions += item.revisionCount;

    }

final prefs =
    await SharedPreferences.getInstance();


final completed =
    prefs.getStringList("completedPages") ?? [];
    final fromPage =
    int.tryParse(
      prefs.getString("manzilFrom") ?? "",
    ) ?? 0;


final toPage =
    int.tryParse(
      prefs.getString("manzilTo") ?? "",
    ) ?? 0;


manzilTotal =
    (toPage >= fromPage && fromPage > 0)
        ? (toPage - fromPage) + 1
        : 0;


manzilCompleted =
    completed.where((e)=>e=="true").length;

    setState(() {

      weakCount = weak;

      strongCount = strong;

      revisionCount = revisions;

    });


  }





  Widget statCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {


    return Expanded(

      child: Card(

        elevation: 5,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(18),

        ),


        child:
        Padding(

          padding:
          const EdgeInsets.all(8),


          child:
          Column(

            children: [


              Icon(

                icon,

                size:25,

                color:color,

              ),


              const SizedBox(
                height:8,
              ),



              Text(

                value,

                style:
                const TextStyle(

                  fontSize:20,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),



              Text(

                title,

                textAlign:
                TextAlign.center,

              ),


            ],

          ),

        ),

      ),

    );


  }






  Widget actionCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      Widget page,
      ) {


    return InkWell(

      onTap: (){


        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) => page,

          ),

        );


      },
      


      child:
      
      Card(

        elevation:5,


        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(20),

        ),


        child:
        Padding(

          padding:
          const EdgeInsets.all(10),


          child:
          Column(

            mainAxisAlignment:
            MainAxisAlignment.center,


            children: [


              CircleAvatar(

                radius:22,

                backgroundColor:
                color,


                child:
                Icon(

                  icon,

                  color:
                  Colors.white,

                  size:
                  24,

                ),

              ),



              const SizedBox(
                height:10,
              ),



              Text(

                title,

                textAlign:
                TextAlign.center,


                style:
                const TextStyle(

                  fontWeight:
                  FontWeight.bold,

                ),

              ),


            ],

          ),

        ),

      ),

    );

  }
  





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
      const Color(0xffF5F7F2),



      appBar:
      AppBar(

        title:
        const Text(
          "حافظ قرآن",
        ),

        centerTitle:
        true,

        backgroundColor:
        Colors.green.shade800,

      ),




      body:
      SingleChildScrollView(


        padding:
        const EdgeInsets.all(20),



        child:
        Column(


          children: [



            Container(

              width:
              double.infinity,


              padding:
              const EdgeInsets.all(15),


              decoration:
              BoxDecoration(

                gradient:
                LinearGradient(

                  colors:[

                    Colors.green.shade900,

                    Colors.green.shade500,

                  ],

                ),


                borderRadius:
                BorderRadius.circular(25),

              ),



              child:
              const Column(

                children: [


                  Icon(

                    Icons.auto_stories,

                    color:
                    Colors.amber,

                    size:
                    40,

                  ),



                  SizedBox(
                    height:10,
                  ),



                  Text(

                    "السلام علیکم",

                    style:
                    TextStyle(

                      color:
                      Colors.white,

                      fontSize:
                      22,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),



                  Text(

                    "آپ کا حفظ مضبوط رہے",

                    style:
                    TextStyle(

                      color:
                      Colors.white70,

                      fontSize:
                      16,

                    ),

                  ),

                ],

              ),

            ),





            const SizedBox(
              height:25,
            ),




            Row(

              children: [

                statCard(

                  "کمزور آیات",

                  "$weakCount",

                  Icons.warning,

                  Colors.red,

                ),


                statCard(

                  "مضبوط آیات",

                  "$strongCount",

                  Icons.check_circle,

                  Colors.green,

                ),

              ],

            ),




            Row(

              children: [


                statCard(

                  "کل دہرائی",

                  "$revisionCount",

                  Icons.repeat,

                  Colors.blue,

                ),



                statCard(

                  "حفظ حالت",

                  "${strongCount + weakCount}",

                  Icons.bar_chart,

                  Colors.orange,

                ),


              ],

            ),
Card(

  elevation: 4,


  child:

  Padding(

    padding:
    const EdgeInsets.all(12),


    child:
    Column(

      children: [


        const Text(
          "📖 آج کی منزل",
          style:
          TextStyle(
            fontWeight:
            FontWeight.bold,
            fontSize:18,
          ),
        ),


        const SizedBox(
          height:10,
        ),


        Text(
          "کل صفحات: $manzilTotal\n"
          "مکمل: $manzilCompleted",
          textAlign:
          TextAlign.center,
        ),


        const SizedBox(
          height:10,
        ),


        LinearProgressIndicator(

          value:
          manzilTotal == 0
              ? 0
              :
          manzilCompleted / manzilTotal,

        ),


        const SizedBox(
          height:8,
        ),


        Text(
          "${manzilTotal == 0 ? 0 : ((manzilCompleted / manzilTotal) * 100).toInt()}% مکمل",
        ),


      ],

    ),

  ),

),



            const SizedBox(
              height:25,
            ),




            GridView.count(

              shrinkWrap:true,

              physics:
              const NeverScrollableScrollPhysics(),


              crossAxisCount:2,

              crossAxisSpacing:8,

              mainAxisSpacing:8,


             children: [
  actionCard(
    context,
    "📖 قرآن پڑھیں",
    Icons.menu_book,
    Colors.green,
    const SurahListPage(),
  ),

  actionCard(
    context,
    "🕌 آج کا پلان",
    Icons.today,
    Colors.green,
    const DailyPlanPage(),
  ),
                actionCard(

                  context,

                  "🔁 آج کی دہرائی",

                  Icons.repeat,

                  Colors.blue,

                  const RevisionPage(),

                ),



                actionCard(

                  context,

                  "📖 محفوظ آیات",

                  Icons.menu_book,

                  Colors.green,

                  const MemorizedPage(),

                ),



                actionCard(

  context,

  "📖 میرا حفظ شامل کریں",

  Icons.add_circle,

  Colors.green,

  const HafizImportPage(),

),



                actionCard(

                  context,

                  "📊 حفظ کی حالت",

                  Icons.bar_chart,

                  Colors.orange,

                  const ProgressPage(),

                ),



                actionCard(

                  context,

                  "🕌 میری منزل",

                  Icons.auto_stories,

                  Colors.teal,

                  const ManzilPage(),

                ),
              ],

            ),


          ],

        ),

      ),


    );


  }


}