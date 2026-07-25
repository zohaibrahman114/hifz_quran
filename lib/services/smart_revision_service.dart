import '../models/ayah_progress.dart';
import 'progress_service.dart';



class SmartRevisionService {


  final ProgressService progressService =
      ProgressService();




  // آج کی Smart Revision List
  Future<List<AyahProgress>>
  getSmartRevisionList() async {


    final all =
        await progressService.getAllProgress();



    // صرف وہ آیات جن کی revision چاہیے
    final revisionList =
        all.where((ayah) {


      return ayah.status == "weak" ||
          ayah.status == "medium" ||
          ayah.status == "strong";


    }).toList();





    // Priority کے حساب سے ترتیب

    revisionList.sort((a, b) {


      int scoreA =
          calculatePriority(a);


      int scoreB =
          calculatePriority(b);



      return scoreB.compareTo(scoreA);


    });





    // روزانہ زیادہ سے زیادہ 10 آیات

    if(revisionList.length > 10){

      return revisionList
          .take(10)
          .toList();

    }



    return revisionList;


  }







  int calculatePriority(
      AyahProgress ayah) {


    int score = 0;



    // Weak سب سے پہلے

    if(ayah.status == "weak"){


      score += 100;


    }


    else if(ayah.status == "medium"){


      score += 50;


    }


    else {


      score += 10;


    }






    // کم دہرائی والی آیات کو ترجیح

    if(ayah.revisionCount == 0){


      score += 40;


    }


    else if(ayah.revisionCount < 3){


      score += 30;


    }


    else if(ayah.revisionCount < 10){


      score += 15;


    }







    // آخری revision کا فرق

    if(ayah.lastRevision.isNotEmpty){


      try{


        final lastDate =
            DateTime.parse(
              ayah.lastRevision,
            );



        final days =

            DateTime.now()
                .difference(lastDate)
                .inDays;



        if(days >= 7){


          score += 40;


        }

        else if(days >= 3){


          score += 20;


        }



      }

      catch(e){



      }


    }



    return score;


  }








  // صرف کمزور آیات

  Future<List<AyahProgress>>
  getWeakPriority() async {


    final list =
        await getSmartRevisionList();



    return list.where((ayah){


      return ayah.status == "weak";


    }).toList();


  }






  // صرف آج کی priority summary

  Future<Map<String,int>>
  getRevisionSummary() async {


    final list =
        await getSmartRevisionList();



    int weak =

        list.where(
              (a)=>a.status=="weak",
        ).length;



    int medium =

        list.where(
              (a)=>a.status=="medium",
        ).length;



    int strong =

        list.where(
              (a)=>a.status=="strong",
        ).length;




    return {


      "weak": weak,

      "medium": medium,

      "strong": strong,


    };


  }



}