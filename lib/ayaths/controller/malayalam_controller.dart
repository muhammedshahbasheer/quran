import 'package:get/get.dart';
import '../../services/surah_services.dart';

enum TranslationMode { malayalam, english, both }

class TranslationController extends GetxController {
  final int surahNumber;
  TranslationController(this.surahNumber);

  final SurahService _service = SurahService();

  var openedAyah = (-1).obs;

  var malayalam = <int, String>{}.obs;
  var english = <int, String>{}.obs;

  var loading = false.obs;
  var mode = TranslationMode.malayalam.obs;

  void setMode(TranslationMode newMode) {
    mode.value = newMode;
  }

  Future<void> toggleTranslation(int ayahNumber) async {
    if (openedAyah.value == ayahNumber) {
      openedAyah.value = -1;
      return;
    }

    openedAyah.value = ayahNumber;

    loading.value = true;

    if (!malayalam.containsKey(ayahNumber)) {
      malayalam[ayahNumber] =
      await _service.fetchMalayalamAyah(surahNumber, ayahNumber);
    }

    if (!english.containsKey(ayahNumber)) {
      english[ayahNumber] =
      await _service.fetchEnglishAyah(surahNumber, ayahNumber);
    }

    loading.value = false;
  }


}
