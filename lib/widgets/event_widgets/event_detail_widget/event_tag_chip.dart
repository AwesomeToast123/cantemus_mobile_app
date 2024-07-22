import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventTagChip extends StatelessWidget {
  const EventTagChip({
    required this.tagName,
    super.key,
  });

  final String tagName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: paddingTagChip),
      child: Row(
        children: [
          Container(
            width: tagChipWidth,
            height: tagChipHeight,
            decoration: const BoxDecoration(
              borderRadius:
                  BorderRadius.all(Radius.circular(circularRadiusTagChip)),
              color: brown,
            ),
            child: FittedBox(
              alignment: Alignment.center,
              fit: BoxFit.scaleDown,
              child: Text(
                tagName,
                style: const TextStyle(
                  color: white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const Gap(eventTagChipGap),
        ],
      ),
    );
  }
}
