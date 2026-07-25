import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages_list_page.dart';
import 'home_page.dart';

import 'progress_page.dart';
import 'profile_page.dart';
import 'revision_page.dart';


class MainNavigation extends StatefulWidget {

  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();

}



class _MainNavigationState extends State<MainNavigation> {


  int currentIndex = 0;

  String userType = "student";


  @override
  void initState() {

    super.initState();

    loadUserType();

  }



  Future<void> loadUserType() async {

    final prefs =
        await SharedPreferences.getInstance();


    setState(() {

      userType =
          prefs.getString("userType") ?? "student";

    });

  }





  @override
  Widget build(BuildContext context) {


    final bool isHafiz =
        userType == "hafiz";



    final List<Widget> pages = isHafiz

        ? const [
  HomePage(),
  PagesListPage(),
  RevisionPage(),
  ProgressPage(),
  ProfilePage(),
]

        : const [

            HomePage(),

          PagesListPage(),

            ProgressPage(),

            ProfilePage(),

          ];





    return Scaffold(


      body:
      IndexedStack(

        index:
        currentIndex,

        children:
        pages,

      ),



      bottomNavigationBar:

      BottomNavigationBar(


        currentIndex:
        currentIndex,


        selectedItemColor:
        Colors.green,


        unselectedItemColor:
        Colors.grey,


        type:
        BottomNavigationBarType.fixed,


        onTap:(index){


          setState((){

            currentIndex =
                index;

          });


        },



        items: isHafiz

            ? const [
  BottomNavigationBarItem(
    icon: Icon(Icons.home),
    label: "ہوم",
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.menu_book),
    label: "صفحات",
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.repeat),
    label: "دہرائی",
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.bar_chart),
    label: "پیش رفت",
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.person),
    label: "پروفائل",
  ),
]


            : const [

          BottomNavigationBarItem(

            icon:
            Icon(Icons.home),

            label:
            "ہوم",

          ),


          BottomNavigationBarItem(

            icon:
            Icon(Icons.menu_book),

            label:
            "صفحات",

          ),


          BottomNavigationBarItem(

            icon:
            Icon(Icons.bar_chart),

            label:
            "پیش رفت",

          ),


          BottomNavigationBarItem(

            icon:
            Icon(Icons.person),

            label:
            "پروفائل",

          ),

        ],


      ),


    );


  }


}