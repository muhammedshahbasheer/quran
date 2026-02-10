import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/mushaf_controller.dart';

class MushafPage extends StatelessWidget {
  final int pageNumber;

  const MushafPage({super.key, required this.pageNumber});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      MushafController(pageNumber),
      tag: 'page_$pageNumber',
    );

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Text(
            controller.ayahText.value,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 20,
              height: 2.1,
              fontFamily: 'AmiriQuran', // IMPORTANT
            ),
          ),
        ),
      );
    });
  }
}
