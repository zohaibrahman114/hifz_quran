import '../models/ayah_progress.dart';
import 'progress_service.dart';


class RevisionEngine {


  final ProgressService progressService =
      ProgressService();



  // کمزور آیات
  Future<List<AyahProgress>> getWeakRevision() async {

    final all =
        await progressService.getAllProgress();


    return all.where((ayah) {

      return ayah.status == "weak";

    }).toList();

  }





  // درمیانی آیات
  Future<List<AyahProgress>> getMediumRevision() async {


    final all =
        await progressService.getAllProgress();



    return all.where((ayah) {


      return ayah.status == "medium";


    }).toList();


  }





  // مضبوط آیات
  Future<List<AyahProgress>> getStrongAyahs() async {


    final all =
        await progressService.getAllProgress();



    return all.where((ayah) {


      return ayah.status == "strong";


    }).toList();


  }





  // آج کی ترجیحی دہرائی
  Future<List<AyahProgress>> getTodayRevision() async {


  final all =
      await progressService.getAllProgress();



  all.sort((a,b){


    int scoreA = 0;
    int scoreB = 0;



    if(a.status == "weak"){
      scoreA += 100;
    }
    else if(a.status == "medium"){
      scoreA += 50;
    }
    else{
      scoreA += 10;
    }



    if(b.status == "weak"){
      scoreB += 100;
    }
    else if(b.status == "medium"){
      scoreB += 50;
    }
    else{
      scoreB += 10;
    }



    if(a.revisionCount < 3){
      scoreA += 30;
    }


    if(b.revisionCount < 3){
      scoreB += 30;
    }



    return scoreB.compareTo(scoreA);


  });



  return all;


}



}