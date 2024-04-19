import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class HeaderCardWidget extends StatelessWidget {
  const HeaderCardWidget({
    required this.title,
    required this.navigateScreen,
    super.key,
  });

  final String title;
  final VoidCallback navigateScreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: brown,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radiusHeader),
          topRight: Radius.circular(radiusHeader),
        ),
      ),
      height: headerHeight,
      padding: const EdgeInsets.all(paddingHeaderCard),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: white,
              fontSize: titleFontHeader,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Gap(gapHeaderCard),
          GestureDetector(
            onTap: navigateScreen,
            child: const Text(
              viewMoreText,
              style: TextStyle(
                color: white,
                fontSize: viewMoreFontHeader,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
