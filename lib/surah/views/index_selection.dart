import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/helper_/widget_indexlist.dart';
import 'package:quran/mushaf/view/mushaf_pageview.dart';
import 'package:quran/mushaf/view/mushafpdfview.dart';
import 'package:quran/surah/views/juz_listscreen.dart';
import 'package:quran/surah/views/surahlistscreen.dart';

class IndexSelectionScreen extends StatelessWidget {
  const IndexSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Al Quran',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Choose how you want to read',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),

              const SizedBox(height: 40),

              /// 📖 Surah Index Button
              IndexCard(
                title: 'Surah Index',
                subtitle: 'Read by Surah (114)',
                icon: Icons.menu_book_rounded,
                onTap: () => Get.to(() => SurahListPage()),
              ),

              const SizedBox(height: 20),

              /// 🧩 Juz Index Button
              IndexCard(
                title: 'Juz Index',
                subtitle: 'Read by Juz (30)',
                icon: Icons.grid_view_rounded,
                onTap: () => Get.to(() => JuzListScreen()),
              ),
              const SizedBox(height: 20),
              IndexCard(
                title: 'page index',
                subtitle: 'read by pages',
                icon: Icons.pages,
                onTap: () => Get.to(() => MushafPdfViewer()),
              ),
            ],
          ),
        ),
      )
    );
  }
}
