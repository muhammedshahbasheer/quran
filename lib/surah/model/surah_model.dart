class SurahModel {
  final int number;
  final String name;
  final String englishName;
  final int ayahCount;
  final String revelationType;

  SurahModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.ayahCount,
    required this.revelationType,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      ayahCount: json['numberOfAyahs'],
      revelationType: json['revelationType'],
    );
  }
}
