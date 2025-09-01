import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesEmptyScreen extends StatelessWidget {
  const FavoritesEmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: paddingBottom),
      child: Center(
        child:    Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.folder,
              size: iconSize,
              color: brown,
            ),
            Gap(gapEmptyScreen),
            Text(
              favoritesEmptyText,
              style: TextStyle(
                color: brown,
                fontSize: fontSizeNoItems,
                fontWeight: FontWeight.w600,
              ),
            ),
            Gap(gapEmptyScreen),
            Text(
              favoritesEmptyTextSuggestion,
              style: TextStyle(
                color: brown,
                fontSize: fontSizeSuggestion,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
