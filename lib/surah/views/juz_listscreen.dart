import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/juz/view/juzindexscreen.dart';


class JuzListScreen extends StatelessWidget {
  const JuzListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Juz Index'),
        centerTitle: true,
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 30,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final juzNumber = index + 1;

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Get.to(() => JuzScreen(juzNumber: juzNumber));
            },
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.green.withOpacity(0.15),
                    child: Text(
                      juzNumber.toString(),
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Text(
                      'Juz $juzNumber',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: Colors.white38,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
