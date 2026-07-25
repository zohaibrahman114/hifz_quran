class AyahProgress {

  final String ayahKey;

  // strong, medium, weak
  final String status;

  final int revisionCount;

  final String lastRevision;


  AyahProgress({

    required this.ayahKey,

    required this.status,

    required this.revisionCount,

    required this.lastRevision,

  });



  Map<String, dynamic> toJson() {

    return {

      "ayahKey": ayahKey,

      "status": status,

      "revisionCount": revisionCount,

      "lastRevision": lastRevision,

    };

  }



  factory AyahProgress.fromJson(
      Map<String, dynamic> json) {

    return AyahProgress(

      ayahKey:
      json["ayahKey"] ?? "",

      status:
      json["status"] ?? "new",

      revisionCount:
      json["revisionCount"] ?? 0,

      lastRevision:
      json["lastRevision"] ?? "",

    );

  }

}