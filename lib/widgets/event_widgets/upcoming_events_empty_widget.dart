import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UpcomingEventsEmptyWidget extends StatelessWidget {
  const UpcomingEventsEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(paddingEmptyWidget),
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(color: white),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            FontAwesomeIcons.boxOpen,
            size: iconSizeCard,
            color: brown,
          ),
          Text(
            noItemsHere,
            style: TextStyle(
              color: brown,
              fontSize: fontSizeNoItemsCard,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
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
