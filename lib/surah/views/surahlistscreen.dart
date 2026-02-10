import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/ayaths/view/ayahlistscreen.dart';
import 'package:quran/surah/controller/surahcontroller.dart';

class SurahListPage extends StatelessWidget {
  SurahListPage({super.key});

  final SurahController controller = Get.put(SurahController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Al Quran'), centerTitle: true),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }
        return ListView.separated(
          itemCount: controller.surahList.length,
          separatorBuilder: (_, __) => const Divider(height: 0),
          itemBuilder: (context, index) {
            final surah = controller.surahList[index];
            return ListTile(
              onTap: () {
                Get.to(
                  () => AyahScreen(
                    surahNumber: surah.number,
                    surahName: surah.name,
                  ),
                );
              },
              leading: CircleAvatar(child: Text('${surah.number}')),
              title: Text(
                surah.name, // Arabic name
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 18),
              ),
              subtitle: Text('${surah.englishName} • ${surah.ayahCount} Ayahs'),
            );
          },
        );
      }),
    );
  }
}
