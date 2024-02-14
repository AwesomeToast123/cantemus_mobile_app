import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FavoriteItemCardHeader extends StatelessWidget {
  const FavoriteItemCardHeader({
    required this.textStart,
    required this.textEnd,
    super.key,
  });

  final String textStart;
  final String textEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: containerHeight,
      decoration: const BoxDecoration(
        color: white,
        borderRadius: BorderRadius.all(Radius.circular(radiusCardFavorite)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            textStart,
            style: const TextStyle(
              fontSize: eventNameFont,
              color: brown,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Gap(gapNameAndOwner),
          Text(
            textEnd,
            style: const TextStyle(
              fontSize: eventNameFont,
              color: brown,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
