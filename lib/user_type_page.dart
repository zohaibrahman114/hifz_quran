import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_navigation.dart';


class UserTypePage extends StatelessWidget {

  const UserTypePage({super.key});


  Future<void> saveUserType(
      BuildContext context,
      String type,
      ) async {


    final prefs =
        await SharedPreferences.getInstance();


    await prefs.setString(
      "userType",
      type,
    );


    if(context.mounted){

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          const MainNavigation(),

        ),

      );

    }

  }





  Widget buildOption(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Color color,
      String type,
      ) {


    return Card(

      elevation: 5,

      margin:
      const EdgeInsets.only(
        bottom: 20,
      ),


      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(20),

      ),


      child:
      ListTile(


        contentPadding:
        const EdgeInsets.all(20),



        leading:
        CircleAvatar(

          radius: 30,

          backgroundColor:
          color,

          child:
          Icon(

            icon,

            color:
            Colors.white,

            size:
            35,

          ),

        ),



        title:
        Text(

          title,

          style:
          const TextStyle(

            fontSize:22,

            fontWeight:
            FontWeight.bold,

          ),

        ),



        subtitle:
        Padding(

          padding:
          const EdgeInsets.only(
            top:8,
          ),

          child:
          Text(

            subtitle,

            style:
            const TextStyle(

              fontSize:16,

            ),

          ),

        ),



        onTap:(){

          saveUserType(
            context,
            type,
          );

        },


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

        centerTitle:
        true,

        backgroundColor:
        Colors.green,

      ),




      body:
      Padding(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(


          children: [



            const SizedBox(
              height:30,
            ),



            const Text(

              "آپ ایپ کس مقصد کے لیے استعمال کرنا چاہتے ہیں؟",

              textAlign:
              TextAlign.center,


              style:
              TextStyle(

                fontSize:22,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(
              height:30,
            ),




            buildOption(

              context,

              "📖 میں حفظ کر رہا ہوں",

              "نیا سبق، تکرار، ریکارڈنگ اور Progress",

              Icons.menu_book,

              Colors.green,

              "student",

            ),




            buildOption(

              context,

              "🕌 میں حافظ قرآن ہوں",

              "منزل، دہرائی، کمزور آیات اور مضبوطی",

              Icons.auto_stories,

              Colors.blue,

              "hafiz",

            ),



          ],


        ),


      ),


    );


  }

}