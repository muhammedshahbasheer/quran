import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class MushafPdfViewer extends StatefulWidget {
  const MushafPdfViewer({super.key});

  @override
  State<MushafPdfViewer> createState() => _MushafPdfViewerState();
}

class _MushafPdfViewerState extends State<MushafPdfViewer> {
  late PdfControllerPinch _pdfController;
  int _currentPage = 1;
  int _totalPages = 604;
  bool _showPageHint = false;
  double _sliderValue = 1;
  bool _showSlider = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();

    _pdfController = PdfControllerPinch(
      document: PdfDocument.openAsset('assets/pdf/quran_mushaf.pdf'),
    );
  }
  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      setState(() {
        _showSlider = false;
        _showPageHint = false;
      });
    });
  }


  @override
  void dispose() {
    _pdfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(title: const Text('Al Quran'), centerTitle: true),

      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          setState(() {
            _showSlider = !_showSlider;
          });
          if (_showSlider) _startHideTimer();
        },

        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  PdfViewPinch(
                    controller: _pdfController,
                    scrollDirection: Axis.vertical,
                    onPageChanged: (page) {
                      setState(() {
                        _currentPage = page + 1;
                        _sliderValue = _currentPage.toDouble();
                      });
                    },
                  ),

                  // 🔢 Page hint
                  if (_showPageHint)
                    Positioned(
                      bottom: 90,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Page ${_sliderValue.toInt()}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // 🎚️ Auto-hide Slider
            if (_showSlider)
              Slider(
                min: 1,
                max: _totalPages.toDouble(),
                value: _sliderValue,
                divisions: _totalPages,
                onChangeStart: (_) {
                  setState(() {
                    _showPageHint = true;
                  });
                  _hideTimer?.cancel();
                },
                onChanged: (value) {
                  setState(() {
                    _sliderValue = value;
                  });
                },
                onChangeEnd: (value) {
                  setState(() {
                    _showPageHint = false;
                    _currentPage = value.toInt();
                  });
                  _pdfController.jumpToPage(_currentPage - 1);
                  _startHideTimer();
                },
              ),
          ],
        ),
      )


        ,
    );
  }
}
