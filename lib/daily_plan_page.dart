import 'package:flutter/material.dart';

import 'manzil_page.dart';

import 'progress_page.dart';

import 'services/revision_engine.dart';

import 'today_revision_page.dart';
import 'package:shared_preferences/shared_preferences.dart';


class DailyPlanPage extends StatefulWidget {

  const DailyPlanPage({super.key});


  @override
  State<DailyPlanPage> createState() =>
      _DailyPlanPageState();

}



class _DailyPlanPageState extends State<DailyPlanPage> {


  final RevisionEngine engine =
      RevisionEngine();


  int weakCount = 0;

  int mediumCount = 0;

  int todayRevisionCount = 0;
  int manzilTotal = 0;
  int manzilCompleted = 0;
  int dailyPageTarget = 0;
  int dailyAyahTarget = 0;

  int completedTodayPages = 0;
  int completedTodayAyahs = 0;
  int streakDays = 0;

final TextEditingController pageTargetController =
    TextEditingController();


final TextEditingController ayahTargetController =
    TextEditingController();

  @override
  void initState() {

    super.initState();

    loadPlan();
loadTargets();
  }




  Future<void> loadPlan() async {


    final weak =
        await engine.getWeakRevision();


    final medium =
        await engine.getMediumRevision();


    final today =
        await engine.getTodayRevision();

final prefs =
    await SharedPreferences.getInstance();
    dailyPageTarget =
    prefs.getInt("dailyPageTarget") ?? 0;


dailyAyahTarget =
    prefs.getInt("dailyAyahTarget") ?? 0;


final completed =
    prefs.getStringList("completedPages") ?? [];


final from =
    int.tryParse(
      prefs.getString("manzilFrom") ?? "",
    ) ?? 0;


final to =
    int.tryParse(
      prefs.getString("manzilTo") ?? "",
    ) ?? 0;



manzilTotal =
    (to >= from && from > 0)
        ? (to - from) + 1
        : 0;


manzilCompleted =
    completed.where((e)=>e=="true").length;

    completedTodayPages =
    manzilCompleted;


completedTodayAyahs =
    todayRevisionCount;
    
    


streakDays =
    prefs.getInt("streakDays") ?? 0;

    setState(() {


      weakCount =
          weak.length;


      mediumCount =
          medium.length;


      todayRevisionCount =
          today.length;


    });
checkDailyComplete();

  }
  

Future<void> loadTargets() async {

  final prefs =
      await SharedPreferences.getInstance();


  setState(() {

    dailyPageTarget =
        prefs.getInt("dailyPageTarget") ?? 0;


    dailyAyahTarget =
        prefs.getInt("dailyAyahTarget") ?? 0;


    pageTargetController.text =
        dailyPageTarget.toString();


    ayahTargetController.text =
        dailyAyahTarget.toString();

  });

}

Future<void> saveTargets() async {


  final prefs =
      await SharedPreferences.getInstance();



  await prefs.setInt(

    "dailyPageTarget",

    int.tryParse(
      pageTargetController.text,
    ) ?? 0,

  );



  await prefs.setInt(

    "dailyAyahTarget",

    int.tryParse(
      ayahTargetController.text,
    ) ?? 0,

  );



  ScaffoldMessenger.of(context)
      .showSnackBar(

    const SnackBar(

      content:
      Text(
        "✅ آج کا ہدف محفوظ ہوگیا",
      ),

    ),

  );


}
Future<void> checkDailyComplete() async {


  if(
    completedTodayPages >= dailyPageTarget &&
    completedTodayAyahs >= dailyAyahTarget &&
    dailyPageTarget > 0 &&
    dailyAyahTarget > 0
  ){


    final prefs =
        await SharedPreferences.getInstance();


    String today =
        DateTime.now()
            .toString()
            .substring(0,10);



    String? lastDate =
        prefs.getString("lastStreakDate");



    if(lastDate != today){


      int current =
          prefs.getInt("streakDays") ?? 0;



      await prefs.setInt(
        "streakDays",
        current + 1,
      );



      await prefs.setString(
        "lastStreakDate",
        today,
      );



      setState((){

        streakDays =
            current + 1;

      });


    }


  }


}

  Widget planCard(
      String title,
      String subtitle,
      IconData icon,
      Color color,
      Widget page,
      BuildContext context,
      ) {


    return Card(

      elevation:5,


      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(18),

      ),


      child:
      ListTile(


        contentPadding:
        const EdgeInsets.all(15),



        leading:
        CircleAvatar(

          backgroundColor:
          color,

          child:
          Icon(

            icon,

            color:
            Colors.white,

          ),

        ),



        title:
        Text(

          title,

          style:
          const TextStyle(

            fontSize:18,

            fontWeight:
            FontWeight.bold,

          ),

        ),



        subtitle:
        Text(
          subtitle,
        ),



        trailing:
        const Icon(
          Icons.arrow_forward_ios,
        ),



        onTap:(){

          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>page,

            ),

          );

        },


      ),

    );


  }






  Widget statCard(
      String title,
      String value,
      Color color,
      IconData icon,
      ) {


    return Expanded(

      child:
      Card(

        elevation:4,


        child:
        Padding(

          padding:
          const EdgeInsets.all(15),


          child:
          Column(

            children:[


              Icon(

                icon,

                color:
                color,

                size:
                35,

              ),



              const SizedBox(
                height:8,
              ),



              Text(

                value,

                style:
                const TextStyle(

                  fontSize:25,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),



              Text(
                title,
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
          "🕌 آج کا پلان",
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

          children:[



            Card(

              elevation:5,


              color:
              Colors.green.shade700,


              shape:
              RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(25),

              ),


              child:
              const Padding(

                padding:
                EdgeInsets.all(25),


                child:
                Column(

                  children:[


                    Icon(

                      Icons.today,

                      color:
                      Colors.amber,

                      size:
                      55,

                    ),



                    SizedBox(
                      height:10,
                    ),



                    Text(

                      "آج کا حفظ پلان",

                      style:
                      TextStyle(

                        color:
                        Colors.white,

                        fontSize:
                        26,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),



                    Text(

                      "روزانہ تھوڑا مگر مستقل",

                      style:
                      TextStyle(

                        color:
                        Colors.white70,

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

              children:[


                statCard(

                  "کمزور آیات",

                  "$weakCount",

                  Colors.red,

                  Icons.warning,

                ),



                statCard(

                  "دہرائی",

                  "$todayRevisionCount",

                  Colors.blue,

                  Icons.repeat,

                ),


              ],

            ),

Row(

  children: [

    statCard(

      "مسلسل حفظ",

      "$streakDays دن",

      Colors.orange,

      Icons.local_fire_department,

    ),

  ],

),


            Row(

              children:[


                statCard(

                  "درمیانی",

                  "$mediumCount",

                  Colors.orange,

                  Icons.history,

                ),


                statCard(

                  "آج کا ہدف",

                  "${weakCount + mediumCount}",

                  Colors.green,

                  Icons.flag,

                ),


              ],

            ),




            const SizedBox(
              height:25,
            ),

            Card(

  elevation:4,


  child:
  Padding(

    padding:
    const EdgeInsets.all(15),


    child:
    Column(

      children:[


        const Text(

          "🎯 آج کا ہدف",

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



        TextField(

          controller:
          pageTargetController,


          keyboardType:
          TextInputType.number,


          decoration:
          const InputDecoration(

            labelText:
            "کتنے صفحات؟",

            border:
            OutlineInputBorder(),

          ),

        ),



        const SizedBox(
          height:10,
        ),



        TextField(

          controller:
          ayahTargetController,


          keyboardType:
          TextInputType.number,


          decoration:
          const InputDecoration(

            labelText:
            "کتنی آیات؟",

            border:
            OutlineInputBorder(),

          ),

        ),



        const SizedBox(
          height:10,
        ),



        ElevatedButton(

          onPressed:
          saveTargets,


          child:
          const Text(
            "ہدف محفوظ کریں",
          ),

        ),
        const SizedBox(
  height:15,
),

const SizedBox(
  height:20,
),


Card(

  elevation:4,


  child:
  Padding(

    padding:
    const EdgeInsets.all(15),


    child:
    Column(

      children:[


        const Text(

          "📊 آج کی کارکردگی",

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


        const SizedBox(
  height:20,
),


Card(

  elevation:4,


  child:
  Padding(

    padding:
    const EdgeInsets.all(15),


    child:
    Column(

      children:[


      const Text(
  "📈 آج کی پیش رفت",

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
          "صفحات: $completedTodayPages / $dailyPageTarget",
        ),
const SizedBox(
  height:10,
),


LinearProgressIndicator(

  value:

  dailyPageTarget == 0
      ? 0
      :
  completedTodayPages / dailyPageTarget,

),


const SizedBox(
  height:8,
),


Text(

  "${dailyPageTarget == 0 ? 0 : ((completedTodayPages / dailyPageTarget) * 100).toInt()}% صفحات مکمل",

),

        Text(
          "آیات: $completedTodayAyahs / $dailyAyahTarget",
        ),
        const SizedBox(
  height:10,
),


LinearProgressIndicator(

  value:

  dailyAyahTarget == 0
      ? 0
      :
  completedTodayAyahs / dailyAyahTarget,

),


const SizedBox(
  height:8,
),


Text(

  "${dailyAyahTarget == 0 ? 0 : ((completedTodayAyahs / dailyAyahTarget) * 100).toInt()}% آیات مکمل",

),
        


      ],

    ),

  ),

),

      ],

    ),

  ),

),




        const SizedBox(
  height:15,
),


Text(
  "آج کا ہدف: صفحات $dailyPageTarget | آیات $dailyAyahTarget",

  style:
  const TextStyle(
    fontWeight: FontWeight.bold,
  ),

),


      ],

    ),

  ),

),




            planCard(

              "🕌 آج کی منزل",
"کل صفحات: $manzilTotal\nمکمل: $manzilCompleted",

              Icons.auto_stories,

              Colors.teal,

              const ManzilPage(),

              context,

            ),




            planCard(

              "🔁 آج کی دہرائی",

              "Smart Revision System",

              Icons.repeat,

              Colors.blue,

              const TodayRevisionPage(),

              context,

            ),




            planCard(

              "📊 میری پیش رفت",

              "حفظ کی موجودہ حالت",

              Icons.bar_chart,

              Colors.orange,

              const ProgressPage(),

              context,

            ),



          ],

        ),

      ),

    );


  }


}