import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Icon fileTypeIcon(String mark) {
  switch (mark) {
    case '.pdf':
      return const Icon(
        FontAwesomeIcons.solidFilePdf,
        size: iconSizeItemCard,
        color: brown,
      );
    case '.txt':
      return const Icon(
        FontAwesomeIcons.solidFileLines,
        size: iconSizeItemCard,
        color: brown,
      );
    case 'folder':
      return const Icon(
        FontAwesomeIcons.solidFileImage,
        size: iconSizeItemCard,
        color: brown,
      );
    default:
      return const Icon(
        FontAwesomeIcons.solidFileImage,
        size: iconSizeItemCard,
        color: brown,
      );
  }
}
