import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventHeaderCard extends StatelessWidget {
  const EventHeaderCard({
    required this.title,
    super.key,
  });

  final String title;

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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: white,
              fontSize: titleFontHeader,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
