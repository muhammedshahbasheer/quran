import 'package:flutter/material.dart';
import 'package:quran/mushaf/view/singlepage_mushaf.dart';

class MushafPageViewScreen extends StatelessWidget {
  final int initialPage;

  const MushafPageViewScreen({
    super.key,
    this.initialPage = 0, // page 1
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: PageController(initialPage: initialPage),
        itemCount: 604,
        itemBuilder: (context, index) {
          return MushafPage(pageNumber: index + 1);
        },
      ),
    );
  }
}
