import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class MushafController extends GetxController {
  final int pageNumber;
  MushafController(this.pageNumber);

  var ayahText = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPage();
  }

  Future<void> fetchPage() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        'https://api.alquran.cloud/v1/page/$pageNumber/quran-uthmani',
      );

      final response = await http.get(url);
      final body = jsonDecode(response.body);

      final List ayahs = body['data']['ayahs'];

      // Join ayahs exactly as Mushaf
      ayahText.value = ayahs
          .map((e) => e['text'].toString().replaceAll('\n', ''))
          .join(' ');
    } finally {
      isLoading.value = false;
    }
  }
}
