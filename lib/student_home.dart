import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'lesson_page.dart';
import 'revision_page.dart';
import 'progress_page.dart';
import 'pages_page.dart';
import 'memorized_page.dart';
import 'services/progress_service.dart';

import 'models/student_stats.dart';



class StudentHome extends StatefulWidget {

  const StudentHome({super.key});

  @override
  State<StudentHome> createState() =>
      _StudentHomeState();

}



class _StudentHomeState extends State<StudentHome> {


  String studentName = "";

  String teacherName = "";

  String madrasaName = "";

  String todayLesson = "";

  final ProgressService progressService =
    ProgressService();


StudentStats? stats;

  String todayRevision = "";



int totalAyahs = 0;

int revisionTotal = 0;



  @override
  void initState() {

    super.initState();

    loadProfile();

  }
  @override
void didChangeDependencies() {

  super.didChangeDependencies();

  loadProfile();

}




  Future<void> loadProfile() async {


    final prefs =
        await SharedPreferences.getInstance();
final progress =
    await progressService.getAllProgress();


totalAyahs =
    progress.length;


revisionTotal =
    progress.fold(
      0,
      (sum, item) =>
          sum + item.revisionCount,
    );

    setState(() {

      studentName =
          prefs.getString("studentName") ?? "";


      teacherName =
          prefs.getString("teacherName") ?? "";


      madrasaName =
          prefs.getString("madrasaName") ?? "";


      todayLesson =
          prefs.getString("todayLesson") ?? "";


      todayRevision =
          prefs.getString("todayRevision") ?? "";


    });


  }





  Widget dashboardCard(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Color color,
      Widget page,
      ) {


    return InkWell(

      onTap: () async {


  await Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) => page,

    ),

  );


  loadProfile();


},



      child:
      Card(

        elevation:
        5,


        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(22),

        ),



        child:
        Container(

          padding:
          const EdgeInsets.all(20),



          child:
          Column(

            mainAxisAlignment:
            MainAxisAlignment.center,


            children: [



              CircleAvatar(

                radius:
                30,


                backgroundColor:
                color,


                child:
                Icon(

                  icon,

                  color:
                  Colors.white,

                  size:
                  32,

                ),

              ),




              const SizedBox(
                height:12,
              ),




              Text(

                title,

                textAlign:
                TextAlign.center,


                style:
                const TextStyle(

                  fontSize:18,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),




              const SizedBox(
                height:5,
              ),




              Text(

                subtitle,

                textAlign:
                TextAlign.center,


                style:
                const TextStyle(

                  color:
                  Colors.grey,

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
      const Color(0xffF4F7FA),




      appBar:
      AppBar(

        title:
        const Text(
          "حفظ القرآن",
        ),

        backgroundColor:
        Colors.green.shade700,

        centerTitle:
        true,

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

              maxWidth:
              900,

            ),



            child:
            Column(


              children: [



                Container(

                  width:
                  double.infinity,


                  padding:
                  const EdgeInsets.all(25),



                  decoration:
                  BoxDecoration(

                    gradient:
                    LinearGradient(

                      colors:[

                        Colors.green.shade800,

                        Colors.green.shade500,

                      ],

                    ),


                    borderRadius:
                    BorderRadius.circular(25),

                  ),



                  child:
                  Column(

                    children: [



                      const Icon(

                        Icons.menu_book,

                        size:
                        55,

                        color:
                        Colors.white,

                      ),




                      const SizedBox(
                        height:12,
                      ),





                      Text(

                        "السلام علیکم",

                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                          fontSize:
                          28,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),





                      Text(

                        studentName.isEmpty
                            ? "طالب علم"
                            : studentName,


                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                          fontSize:
                          22,

                        ),

                      ),




                      if(madrasaName.isNotEmpty)

                        Text(

                          madrasaName,

                          style:
                          const TextStyle(

                            color:
                            Colors.white70,

                          ),

                        ),




                    ],

                  ),

                ),





                const SizedBox(
                  height:25,
                ),





                Card(

                  elevation:
                  4,


                  child:
                  Column(

                    children:[


                      ListTile(

                        leading:
                        const Icon(

                          Icons.menu_book,

                          color:
                          Colors.green,

                        ),

                        title:
                        const Text(
                          "آج کا سبق",
                        ),

                        subtitle:
                        Text(

                          todayLesson.isEmpty
                              ? "ابھی درج نہیں ہوا"
                              : todayLesson,

                        ),

                      ),




                      const Divider(),




                      ListTile(

                        leading:
                        const Icon(

                          Icons.repeat,

                          color:
                          Colors.blue,

                        ),


                        title:
                        const Text(
                          "آج کی دہرائی",
                        ),


                        subtitle:
                        Text(

                          todayRevision.isEmpty
                              ? "ابھی درج نہیں ہوئی"
                              : todayRevision,

                        ),


                      ),



                    ],

                  ),

                ),




                const SizedBox(
                  height:25,
                ),

Card(

  elevation: 4,

  child:

  Padding(

    padding:
    const EdgeInsets.all(15),

    child:

    Column(

      children: [

        const Text(

          "📊 میری پیش رفت",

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
          "کل محفوظ آیات: $totalAyahs",
        ),


        Text(
          "کل دہرائی: $revisionTotal",
        ),


      ],

    ),

  ),

),




                GridView.count(

                  shrinkWrap:
                  true,


                  physics:
                  const NeverScrollableScrollPhysics(),


                  crossAxisCount:
                  MediaQuery.of(context).size.width > 700
                      ? 3
                      : 2,



                  crossAxisSpacing:
                  15,


                  mainAxisSpacing:
                  15,



                  children:[



                    dashboardCard(

                      context,

                      "📖 آج کا سبق",

                      "نیا حفظ شروع کریں",

                      Icons.menu_book,

                      Colors.green,

                      const LessonPage(),

                    ),




                    dashboardCard(

                      context,

                      "🔁 آج کی دہرائی",

                      "پرانا سبق مضبوط کریں",

                      Icons.repeat,

                      Colors.blue,

                      const RevisionPage(),

                    ),




                    dashboardCard(

                      context,

                      "📊 میری پیش رفت",

                      "حفظ کی رپورٹ",

                      Icons.bar_chart,

                      Colors.orange,

                      const ProgressPage(),

                    ),




                    dashboardCard(

                      context,

                      "✅ محفوظ آیات",

                      "یاد شدہ آیات",

                      Icons.check_circle,

                      Colors.green.shade800,

                      const MemorizedPage(),

                    ),




                    dashboardCard(

                      context,

                      "📄 قرآن صفحات",

                      "صفحات دیکھیں",

                      Icons.menu_book_outlined,

                      Colors.teal,

                      const PagesPage(),

                    ),



                  ],

                ),



              ],

            ),

          ),

        ),

      ),


    );


  }


}