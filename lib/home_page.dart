import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'student_home.dart';
import 'hafiz_home.dart';


class HomePage extends StatefulWidget {

  const HomePage({super.key});


  @override
  State<HomePage> createState() =>
      _HomePageState();

}



class _HomePageState extends State<HomePage> {


  String userType = "";



  @override
  void initState() {

    super.initState();

    loadType();

  }




  Future<void> loadType() async {


    final prefs =
        await SharedPreferences.getInstance();


    setState(() {


      userType =
          prefs.getString("userType")
          ?? "student";


    });


  }




  @override
  Widget build(BuildContext context) {


    if(userType.isEmpty){


      return const Scaffold(

        body:
        Center(

          child:
          CircularProgressIndicator(),

        ),

      );


    }




    if(userType == "hafiz"){


      return const HafizHome();


    }



    return const StudentHome();



  }


}