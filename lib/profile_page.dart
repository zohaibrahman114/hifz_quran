import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class ProfilePage extends StatefulWidget {

  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();

}



class _ProfilePageState extends State<ProfilePage> {


  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController teacherController =
      TextEditingController();

  final TextEditingController madrasaController =
      TextEditingController();

  final TextEditingController startDateController =
      TextEditingController();


  String userType = "";



  @override
  void initState() {

    super.initState();

    loadProfile();

  }




  Future<void> loadProfile() async {


    final prefs =
        await SharedPreferences.getInstance();



    setState(() {


      nameController.text =
          prefs.getString('studentName') ?? "";


      teacherController.text =
          prefs.getString('teacherName') ?? "";


      madrasaController.text =
          prefs.getString('madrasaName') ?? "";


      startDateController.text =
          prefs.getString('startDate') ?? "";


      userType =
          prefs.getString('userType') ?? "";


    });


  }





  Future<void> saveProfile() async {


    final prefs =
        await SharedPreferences.getInstance();



    await prefs.setString(
        'studentName',
        nameController.text);



    await prefs.setString(
        'teacherName',
        teacherController.text);



    await prefs.setString(
        'madrasaName',
        madrasaController.text);



    await prefs.setString(
        'startDate',
        startDateController.text);



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "✅ پروفائل کامیابی سے محفوظ ہو گیا",
        ),

      ),

    );


  }





  String getUserTypeName() {


    if(userType == "hafiz") {

      return "🕌 حافظ قرآن";

    }


    if(userType == "student") {

      return "📖 حفظ طالب علم";

    }


    return "منتخب نہیں";

  }






  Widget buildTextField(
      TextEditingController controller,
      String label,
      IconData icon,
      ) {


    return Padding(

      padding:
      const EdgeInsets.only(
        bottom:15,
      ),


      child:
      TextField(

        controller:
        controller,


        decoration:
        InputDecoration(

          labelText:
          label,


          prefixIcon:
          Icon(
            icon,
            color:
            Colors.green,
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
          "طالب علم کا پروفائل",
        ),

        backgroundColor:
        Colors.green,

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



            const CircleAvatar(

              radius:
              45,

              backgroundColor:
              Colors.green,

              child:
              Icon(

                Icons.person,

                color:
                Colors.white,

                size:
                50,

              ),

            ),




            const SizedBox(
              height:25,
            ),




            Card(

              elevation:
              3,


              child:
              ListTile(

                leading:
                const Icon(

                  Icons.category,

                  color:
                  Colors.green,

                ),


                title:
                const Text(
                  "استعمال کی قسم",
                ),


                subtitle:
                Text(
                  getUserTypeName(),
                ),

              ),

            ),




            const SizedBox(
              height:20,
            ),




            buildTextField(

              nameController,

              "طالب علم کا نام",

              Icons.person,

            ),



            buildTextField(

              teacherController,

              "استاد کا نام",

              Icons.school,

            ),



            buildTextField(

              madrasaController,

              "مدرسہ",

              Icons.location_city,

            ),



            buildTextField(

              startDateController,

              "آغازِ حفظ",

              Icons.calendar_today,

            ),




            const SizedBox(
              height:25,
            ),




            SizedBox(

              width:
              double.infinity,

              height:
              55,


              child:
              ElevatedButton.icon(


                onPressed:
                saveProfile,


                icon:
                const Icon(
                  Icons.save,
                ),


                label:
                const Text(

                  "محفوظ کریں",

                  style:
                  TextStyle(
                    fontSize:18,
                  ),

                ),



                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.green,

                  foregroundColor:
                  Colors.white,

                ),


              ),

            ),



          ],

        ),

      ),


    );


  }


}