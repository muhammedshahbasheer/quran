import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/surah/views/index_selection.dart';
import 'package:quran/surah/views/surahlistscreen.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Navigate after delay
    Future.delayed(const Duration(seconds: 2), () {
      Get.off(() => IndexSelectionScreen());
    });

    return Scaffold(
      body: Stack(
        children: [

          // 🖼 Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/quransplash.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Text("Read Recite Reflect"),
            ),
          ),
        
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Colors.white,
                backgroundColor: Colors.white24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
