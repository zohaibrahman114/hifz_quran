import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/ayah_progress.dart';
import '../models/student_stats.dart';



class ProgressService {



  Future<void> saveAyahProgress(
      AyahProgress progress) async {


    final prefs =
        await SharedPreferences.getInstance();



    List<String> saved =
        prefs.getStringList("ayahProgress") ?? [];



    saved.removeWhere((item) {


      final data =
          jsonDecode(item);


      return data["ayahKey"] ==
          progress.ayahKey;


    });




    saved.add(

      jsonEncode(

        progress.toJson(),

      ),

    );




    await prefs.setStringList(

      "ayahProgress",

      saved,

    );


  }







  Future<List<AyahProgress>>
  getAllProgress() async {


    final prefs =
        await SharedPreferences.getInstance();



    List<String> saved =

        prefs.getStringList("ayahProgress")
        ?? [];




    return saved.map((item) {


      return AyahProgress.fromJson(

        jsonDecode(item),

      );


    }).toList();


  }







  Future<List<AyahProgress>>
  getWeakAyahs() async {


    final all =
        await getAllProgress();



    return all.where((item) {


      return item.status == "weak";


    }).toList();



  }







  Future<StudentStats>
  getStudentStats() async {


    final all =
        await getAllProgress();




    int totalAyahs =
        all.length;




    int totalRevision =


        all.fold(

          0,

          (sum, item) =>

              sum + item.revisionCount,

        );





    return StudentStats(

      totalAyahs:
      totalAyahs,


      totalRevision:
      totalRevision,


      todayLesson:
      0,


      todayRevision:
      0,


      streakDays:
      0,


    );


  }
Future<void> increaseRevision(
    String ayahKey) async {


  final all =
      await getAllProgress();



  final index =
      all.indexWhere(
        (item) =>
        item.ayahKey == ayahKey,
      );



  if(index != -1){


    final old =
        all[index];



    final updated =
    AyahProgress(

      ayahKey:
      old.ayahKey,


      status:
      old.status,


      revisionCount:
      old.revisionCount + 1,


      lastRevision:
      DateTime.now()
          .toString()
          .substring(0,10),


    );



    await saveAyahProgress(
      updated,
    );


  }


}


}