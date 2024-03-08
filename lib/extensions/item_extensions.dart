import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_list_card.dart';

extension ListItemCardExt on ListItemCard {
  Icon someWidget(int mark) {
    switch (mark) {
      case 0:
        return const Icon(
          FontAwesomeIcons.solidFilePdf,
          size: iconSizeItemCard,
          color: brown,
        );
      case 1:
        return const Icon(
          FontAwesomeIcons.solidFileLines,
          size: iconSizeItemCard,
          color: brown,
        );
      case 2:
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
}
