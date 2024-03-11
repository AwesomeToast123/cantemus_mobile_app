import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class PdfThumbnailWidget extends StatefulWidget {
  const PdfThumbnailWidget({
    required this.path,
    required this.height,
    required this.width,
    super.key,
  });

  final String path;
  final double height;
  final double width;

  @override
  State<PdfThumbnailWidget> createState() => _PdfThumbnailWidgetState();
}

class _PdfThumbnailWidgetState extends State<PdfThumbnailWidget> {
  late PDFViewController? controller;
  Uint8List? imageBytes;

  int? page = 1;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: widget.height,
        width: widget.width,
        child: PDFView(
          fitPolicy: FitPolicy.BOTH,
          filePath: 'pdf/Zum.pdf',
          onRender: (_pages) {
            setState(() {
              page = _pages;
            });
          },
          defaultPage: 1,
          onViewCreated: (PDFViewController pdfViewCotroller) {
            controller = pdfViewCotroller;
          },
        ),
      ),
    );
  }
}
