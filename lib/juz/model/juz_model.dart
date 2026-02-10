class JuzAyahModel {
  final int surahNumber;
  final int ayahNumber;
  final String text;

  JuzAyahModel({
    required this.surahNumber,
    required this.ayahNumber,
    required this.text,
  });

  factory JuzAyahModel.fromJson(Map<String, dynamic> json) {
    return JuzAyahModel(
      surahNumber: json['surah']['number'],
      ayahNumber: json['numberInSurah'],
      text: json['text'],
    );
  }
}
