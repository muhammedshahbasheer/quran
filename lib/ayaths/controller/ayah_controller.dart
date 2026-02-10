import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/ayaths/model/ayaths_model.dart';
import 'package:quran/services/surah_services.dart';

class AyahController extends GetxController {
  final int surahNumber;
  final String surahName;

  AyahController({required this.surahNumber, required this.surahName});

  final SurahService _service = SurahService();

  // 📖 Data
  var ayahs = <AyahModel>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  // ▶️ Play / scroll
  final ScrollController scrollController = ScrollController();
  var isPlaying = false.obs;
  var currentIndex = 0.obs;
  var isAutoScrolling = false.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();

    fetchAyahs();

    // ✅ Scroll listener HERE (Stateless safe)
    scrollController.addListener(() {
      // ❌ Ignore scroll events caused by auto-scroll
      if (isAutoScrolling.value) return;

      // ✅ Only react to USER scroll
      updateIndexFromScroll();
    });
  }

  Future<void> fetchAyahs() async {
    try {
      isLoading.value = true;
      ayahs.assignAll(await _service.fetchSurahAyahs(surahNumber));
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Sync index from scroll
  void updateIndexFromScroll({double estimatedHeight = 10}) {
    final index = (scrollController.offset / estimatedHeight).round();
    if (index >= 0 && index < ayahs.length) {
      currentIndex.value = index;
    }
  }

  /// ▶️ Play auto scroll
  void startAutoScroll({
    double scrollStep = 180,
    Duration interval = const Duration(seconds: 2),
  }) {
    if (isPlaying.value) return;

    isPlaying.value = true;
    isAutoScrolling.value = true;

    _timer = Timer.periodic(interval, (_) {
      final maxScroll = scrollController.position.maxScrollExtent;
      final nextOffset = scrollController.offset + scrollStep;

      if (nextOffset >= maxScroll) {
        stopAutoScroll();
        return;
      }

      scrollController.animateTo(
        nextOffset,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    });
  }

  /// ⏸ Pause
  void stopAutoScroll() {
    isPlaying.value = false;
    isAutoScrolling.value = false;
    _timer?.cancel();
    _timer = null;
  }

  @override
  void onClose() {
    scrollController.dispose();
    _timer?.cancel();
    super.onClose();
  }
}
