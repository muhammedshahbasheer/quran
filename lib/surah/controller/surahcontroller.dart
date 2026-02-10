import 'package:get/get.dart';
import 'package:quran/services/surah_services.dart';
import 'package:quran/surah/model/surah_model.dart';


class SurahController extends GetxController {

  final SurahService _service = SurahService();

  var surahList = <SurahModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    fetchSurahs();
    super.onInit();
  }

  Future<void> fetchSurahs() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _service.fetchAllSurahs();
      surahList.assignAll(result);

    } catch (e) {
      errorMessage.value = 'Failed to load Surahs';
    } finally {
      isLoading.value = false;
    }
  }
}
