import 'package:flutter/material.dart';

import 'services/hafiz_import_service.dart';



class HafizImportPage extends StatefulWidget {

  const HafizImportPage({super.key});


  @override
  State<HafizImportPage> createState() =>
      _HafizImportPageState();
      

}



class _HafizImportPageState
    extends State<HafizImportPage> {


  final HafizImportService importService =
      HafizImportService();



  final TextEditingController pageController =
      TextEditingController();
String selectedStatus = "medium";



  Future<void> importPage() async {


    int? page =
        int.tryParse(
          pageController.text,
        );



    if(page == null){

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:
          Text(
            "صفحہ نمبر درج کریں",
          ),

        ),

      );

      return;

    }



    await importService.importPage(
  page,
  selectedStatus,
);



    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "✅ حفظ کامیابی سے شامل ہوگیا",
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
          "📖 میرا حفظ شامل کریں",
        ),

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


            TextField(

              controller:
              pageController,


              keyboardType:
              TextInputType.number,


              decoration:
              const InputDecoration(

                labelText:
                "صفحہ نمبر",

                border:
                OutlineInputBorder(),

              ),

            ),
const SizedBox(
  height:20,
),


DropdownButtonFormField<String>(

  value: selectedStatus,


  decoration:
  const InputDecoration(

    labelText:
    "حفظ کی حالت",

    border:
    OutlineInputBorder(),

  ),


  items: const [

    DropdownMenuItem(

      value: "strong",

      child:
      Text("🟢 مضبوط"),

    ),


    DropdownMenuItem(

      value: "medium",

      child:
      Text("🟡 دہرائی"),

    ),


    DropdownMenuItem(

      value: "weak",

      child:
      Text("🔴 کمزور"),

    ),

  ],


  onChanged: (value){

    setState((){

      selectedStatus =
          value!;

    });

  },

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
              ElevatedButton(

                onPressed:
                importPage,


                child:
                const Text(
                  "صفحہ شامل کریں",
                ),

              ),

            ),


          ],

        ),

      ),

    );


  }


}