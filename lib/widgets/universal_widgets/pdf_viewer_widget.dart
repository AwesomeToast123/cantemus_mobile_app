import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerWidget extends StatefulWidget {
  const PdfViewerWidget({
    this.pdfLink = 'pdf/Zum.pdf',
    super.key,
  });

  final String pdfLink;

  @override
  State<PdfViewerWidget> createState() => _PdfViewerWidgetState();
}

class _PdfViewerWidgetState extends State<PdfViewerWidget> {
  late PDFViewController pdfViewController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: gold,
        ),
        body: SfPdfViewer.asset(widget.pdfLink));
  }
}
