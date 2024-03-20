import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Icon fileTypeIcon({required String mark, required bool isWindow}) {
  switch (mark) {
    case '.pdf':
      return Icon(
        FontAwesomeIcons.solidFilePdf,
        size: isWindow ? iconSizeWindow : iconSizeItemCard,
        color: brown,
      );
    case '.txt':
      return Icon(
        FontAwesomeIcons.solidFileLines,
        size: isWindow ? iconSizeWindow : iconSizeItemCard,
        color: brown,
      );
    case 'folder':
      return Icon(
        FontAwesomeIcons.solidFileImage,
        size: isWindow ? iconSizeWindow : iconSizeItemCard,
        color: brown,
      );
    default:
      return Icon(
        FontAwesomeIcons.solidFileImage,
        size: isWindow ? iconSizeWindow : iconSizeItemCard,
        color: brown,
      );
  }
}
