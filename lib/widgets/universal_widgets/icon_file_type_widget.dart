import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Icon fileTypeIcon({
  required String mark,
  required double size,
  Color color = brown,
}) {
  switch (mark) {
    case '.pdf':
      return Icon(
        FontAwesomeIcons.solidFilePdf,
        size: size,
        color: color,
      );
    case '.txt':
      return Icon(
        FontAwesomeIcons.solidFileLines,
        size: size,
        color: color,
      );
    case 'folder':
      return Icon(
        FontAwesomeIcons.solidFolder,
        size: size,
        color: color,
      );
    default:
      return Icon(
        FontAwesomeIcons.solidFolder,
        size: size,
        color: color,
      );
  }
}
