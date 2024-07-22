import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TodaysEventEmptyWidget extends StatelessWidget {
  const TodaysEventEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(paddingEmptyWidget),
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(color: white),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            child: const Text(
              todaysEventText,
              style: TextStyle(
                color: brown,
                fontWeight: FontWeight.bold,
                fontSize: fontSizeEventHeader,
              ),
            ),
          ),
          const Icon(FontAwesomeIcons.boxOpen,
              size: iconSizeCard, color: brown),
          const Text(
            noItemsHere,
            style: TextStyle(
              color: brown,
              fontSize: fontSizeNoItemsCard,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Text(
            noItemsSuggestion,
            style: TextStyle(
              color: brown,
              fontSize: fontSizeSuggestionCard,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
