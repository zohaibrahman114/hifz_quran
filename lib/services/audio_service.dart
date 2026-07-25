import 'package:audioplayers/audioplayers.dart';



class AudioService {

  final AudioPlayer player = AudioPlayer();

  //final AudioRecorder recorder = AudioRecorder();



  // قاری کی آیت چلانے کے لیے
  Future<void> playAyahAudio(
      int surahNumber,
      int ayahNumber,
      ) async {

print("Playing: $surahNumber - $ayahNumber");

    String surah =
        surahNumber.toString().padLeft(3, '0');

    String ayah =
        ayahNumber.toString().padLeft(3, '0');


    String fileName =
    "$surah$ayah.mp3";


print(fileName);


await player.play(
  AssetSource(
  'audio/$fileName',
  ),
);

  }



  // طالب علم کی تلاوت شروع
  Future<void> startRecording() async {

}



  // طالب علم کی تلاوت روکنا
  Future<String?> stopRecording() async {

  return null;

}



  // ریکارڈ شدہ آواز چلانا
  Future<void> playRecordedAudio(String path) async {

}



  // آواز بند کرنا
  Future<void> stopAudio() async {

    await player.stop();

  }


}