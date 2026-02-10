import 'package:get/get.dart';
import 'package:quran/ayaths/model/ayaths_model.dart';
import 'package:quran/services/surah_services.dart';

class JuzController extends GetxController {
  final int juzNumber;
  JuzController(this.juzNumber);

  final SurahService _service = SurahService();

  var ayahs = <AyahModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadJuz();
  }

  Future<void> loadJuz() async {
    try {
      isLoading.value = true;
      ayahs.assignAll(await _service.fetchJuz(juzNumber));
    } finally {
      isLoading.value = false;
    }
  }
}
