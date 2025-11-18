class Ayah {
  final int number;
  final String arabicText;
  final String englishText;
  final String audioUrl;

  Ayah({
    required this.number,
    required this.arabicText,
    required this.englishText,
    required this.audioUrl,
  });

  factory Ayah.fromJsonWithTranslation(
      Map<String, dynamic> json, String translation, String audioUrl) {
    return Ayah(
      number: json['numberInSurah'],
      arabicText: json['text'],
      englishText: translation,
      audioUrl: "",
    );
  }
}
