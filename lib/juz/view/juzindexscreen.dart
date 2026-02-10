import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/juz/controller/juz_controller.dart';

class JuzScreen extends StatelessWidget {
  final int juzNumber;

  const JuzScreen({
    super.key,
    required this.juzNumber,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(JuzController(juzNumber));

    return Scaffold(
      appBar: AppBar(
        title: Text('Juz $juzNumber'),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.ayahs.isEmpty) {
          return const Center(child: Text("No Ayahs found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.ayahs.length,
          itemBuilder: (context, index) {
            final ayah = controller.ayahs[index];
            final text = ayah.text.replaceAll('\n', '');

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              color: const Color(0xFF1E1E1E),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // 🔹 Surah + Ayah info (optional but useful)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Ayah ${ayah.number}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white54,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // 🔹 Arabic text
                    Text(
                      text,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 22,
                        height: 2.1,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
