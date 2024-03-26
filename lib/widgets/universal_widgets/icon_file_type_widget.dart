import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Icon fileTypeIcon(
    {required String mark, required bool isWindow, required double size}) {
  switch (mark) {
    case '.pdf':
      return Icon(
        FontAwesomeIcons.solidFilePdf,
        size: size,
        color: brown,
      );
    case '.txt':
      return Icon(
        FontAwesomeIcons.solidFileLines,
        size: size,
        color: brown,
      );
    case 'folder':
      return Icon(
        FontAwesomeIcons.solidFolder,
        size: size,
        color: brown,
      );
    default:
      return Icon(
        FontAwesomeIcons.solidFolder,
        size: size,
        color: brown,
      );
  }
}
