import '../quran_data.dart';
import '../models/ayah_progress.dart';
import 'progress_service.dart';


class HafizImportService {


  final ProgressService progressService =
      ProgressService();



  Future<void> importPage(
    int pageNumber,
    String status) async {


    final ayahs = quranData.where(
      (ayah) =>
      ayah["page"] == pageNumber,
    ).toList();


final existing =
    await progressService.getAllProgress();
    for(final ayah in ayahs){
final alreadyExists =
    existing.any(
      (item) =>
      item.ayahKey ==
      "${ayah["surah"]}_${ayah["ayah"]}",
    );


if(alreadyExists){

  continue;

}

      await progressService.saveAyahProgress(

        AyahProgress(

          ayahKey:
          "${ayah["surah"]}_${ayah["ayah"]}",


          status:
status,


          revisionCount:
          0,


          lastRevision:
          DateTime.now()
              .toString()
              .substring(0,10),

        ),

      );


    }


  }


}