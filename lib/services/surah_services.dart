import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quran/ayaths/model/ayaths_model.dart';
import 'package:quran/constants/appconstants.dart';
import 'package:quran/surah/model/surah_model.dart';

class SurahService {
  /// Get all 114 surahs
  Future<List<SurahModel>> fetchAllSurahs() async {
    final url = Uri.parse(ApiConstants.surah);

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];

      return data.map((e) => SurahModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load Surahs');
    }
  }

  /// Get Arabic Ayahs of a Surah
  Future<List<AyahModel>> fetchSurahAyahs(int surahNumber) async {
    final url = Uri.parse(ApiConstants.ayath(surahNumber));

    final response = await http.get(url);
    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List ayahs = body['data']['ayahs'];
      print(ayahs[0]['text']);

      return ayahs.map((e) => AyahModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load Ayahs');
    }
  }
  Future<String> fetchMalayalamAyah(int surah, int ayah) async {

    final url = Uri.parse(
        "${ApiConstants.baseurl}/ayah/$surah:$ayah/ml.abdulhameed");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['data']['text'];
    } else {
      throw Exception("Failed to load translation");
    }
  }
  Future<String> fetchEnglishAyah(int surah, int ayah) async {
    final url = Uri.parse(
      "${ApiConstants.baseurl}/ayah/$surah:$ayah/en.sahih",
    );

    final response = await http.get(url);
    final body = jsonDecode(response.body);

    return body['data']['text'];
  }
  Future<List<AyahModel>> fetchJuz(int juzNumber) async {
    final url = Uri.parse(
      "${ApiConstants.baseurl}/juz/$juzNumber",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      final List ayahs = body['data']['ayahs'];

      return ayahs.map((e) => AyahModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load Juz $juzNumber");
    }
  }




//
  // /// Get Surah with Translation (later use)
  // Future<List<AyahModel>> fetchSurahTranslation(
  //     int surahNumber,
  //     String edition,
  //     ) async {
  //
  //   final url = Uri.parse(
  //     ApiEndpoints.baseUrl +
  //         ApiEndpoints.surahWithEdition(surahNumber, edition),
  //   );
  //
  //   final response = await http.get(url);
  //
  //   if (response.statusCode == 200) {
  //     final body = jsonDecode(response.body);
  //     final List ayahs = body['data']['ayahs'];
  //
  //     return ayahs.map((e) => AyahModel.fromJson(e)).toList();
  //   } else {
  //     throw Exception('Failed to load Translation');
  //   }
  // }
}
