import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/surah/views/splash.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Al Quran',
      theme: ThemeData.dark(),
      home: SplashScreen(),
    );
  }
}
