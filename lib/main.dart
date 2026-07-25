import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_navigation.dart';
import 'user_type_page.dart';


void main() {
  runApp(const HifzQuranApp());
}


class HifzQuranApp extends StatelessWidget {

  const HifzQuranApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'حفظ القرآن',

      home: const StartPage(),

    );

  }

}



class StartPage extends StatefulWidget {

  const StartPage({super.key});


  @override
  State<StartPage> createState() =>
      _StartPageState();

}



class _StartPageState extends State<StartPage> {


  @override
  void initState() {

    super.initState();

    checkUserType();

  }




  Future<void> checkUserType() async {


    final prefs =
        await SharedPreferences.getInstance();


    String? userType =
        prefs.getString("userType");



    if (!mounted) return;



    if (userType == null) {


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          const UserTypePage(),

        ),

      );


    } else {


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          const MainNavigation(),

        ),

      );


    }


  }




  @override
  Widget build(BuildContext context) {


    return const Scaffold(

      body:

      Center(

        child:

        CircularProgressIndicator(),

      ),

    );


  }


}