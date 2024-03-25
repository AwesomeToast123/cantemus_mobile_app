import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Icon sharedIconFileType({required String mark}) {
  switch (mark) {
    case '.pdf':
      return const Icon(FontAwesomeIcons.solidFilePdf);
    case '.txt':
      return const Icon(FontAwesomeIcons.solidFileLines);
    case 'folder':
      return const Icon(FontAwesomeIcons.solidFileImage);
    default:
      return const Icon(FontAwesomeIcons.solidFileImage);
  }
}
