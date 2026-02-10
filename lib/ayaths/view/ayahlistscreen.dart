import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran/ayaths/controller/malayalam_controller.dart';
import '../controller/ayah_controller.dart';

class AyahScreen extends StatelessWidget {
  final int surahNumber;
  final String surahName;

  const AyahScreen({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  @override
  Widget build(BuildContext context) {
    final translationController = Get.put(TranslationController(surahNumber));
    final controller = Get.put(
      AyahController(surahNumber: surahNumber, surahName: surahName),
      permanent: false,
    );
    final ScrollController scrollController = ScrollController();

    return Scaffold(
      appBar: AppBar(
        title: Text(surahName),
          actions: [
            Obx(() => IconButton(
              icon: Icon(
                controller.isPlaying.value
                    ? Icons.pause
                    : Icons.play_arrow,
              ),
              onPressed: () {
                if (controller.isPlaying.value) {
                  controller.stopAutoScroll();
                } else {
                  controller.startAutoScroll();
                }
              },
            )),
          ],

      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.ayahs.isEmpty) {
          return const Center(child: Text("No Ayahs"));
        }

        return Column(
          children: [
            /// 🔘 Translation Toggle Chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ChoiceChip(
                      label: const Text("Malayalam"),
                      selected:
                          translationController.mode.value ==
                          TranslationMode.malayalam,
                      onSelected: (selected) {
                        if (selected) {
                          translationController.setMode(
                            TranslationMode.malayalam,
                          );
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text("English"),
                      selected:
                          translationController.mode.value ==
                          TranslationMode.english,
                      onSelected: (selected) {
                        if (selected) {
                          translationController.setMode(
                            TranslationMode.english,
                          );
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text("Both"),
                      selected:
                          translationController.mode.value ==
                          TranslationMode.both,
                      onSelected: (selected) {
                        if (selected) {
                          translationController.setMode(TranslationMode.both);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),

            /// 📖 Ayah List
            Expanded(
              child: ListView.builder(controller: controller.scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: controller.ayahs.length,
                itemBuilder: (context, index) {
                  final ayah = controller.ayahs[index];
                  final text = ayah.text.replaceAll('\n', '');

                  return Obx(
                    () => GestureDetector(
                      onTap: () =>
                          translationController.toggleTranslation(ayah.number),

                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        color: const Color(0xFF1E1E1E),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              /// Arabic Text
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      text,
                                      textAlign: TextAlign.right,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        height: 2.1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '﴾${ayah.number}﴿',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.greenAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              /// 🔻 Translation Section
                              /// 🔻 Translation Section
                              if (translationController.openedAyah.value ==
                                  ayah.number) ...[
                                const SizedBox(height: 14),
                                const Divider(),

                                Obx(() {
                                  if (translationController.loading.value) {
                                    return const Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  }

                                  final mode = translationController.mode.value;

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Malayalam
                                      if (mode == TranslationMode.malayalam ||
                                          mode == TranslationMode.both)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                          ),
                                          child: Text(
                                            translationController.malayalam[ayah
                                                    .number] ??
                                                '',
                                            style: const TextStyle(
                                              fontSize: 17,
                                              height: 1.6,
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ),

                                      // English
                                      if (mode == TranslationMode.english ||
                                          mode == TranslationMode.both)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 10,
                                          ),
                                          child: Text(
                                            translationController.english[ayah
                                                    .number] ??
                                                '',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              height: 1.6,
                                              fontStyle: FontStyle.italic,
                                              color: Colors.white60,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                }),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
