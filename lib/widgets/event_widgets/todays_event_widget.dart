import 'package:cantemus_mobile/widgets/event_widgets/todays_event_empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class TodaysEventWidget extends StatelessWidget {
  const TodaysEventWidget({
    this.eventTitle,
    this.eventLocation,
    super.key,
  });

  final bool isEmpty = false;

  final String? eventTitle;
  final String? eventLocation;

  @override
  Widget build(BuildContext context) {
    return isEmpty == false
        ? Container(
            padding: const EdgeInsets.all(paddingTodaysEventWidget),
            height: heightTodaysEvent,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radiusOfCardEvent),
              color: white,
            ),
            child: Column(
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
                const Gap(gapBetweenEventAndPlace),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      const Gap(gapAdjustmentPositionNamePlace),
                      Text(
                        eventTitle!,
                        style: const TextStyle(
                          color: charcoal,
                          fontWeight: FontWeight.w600,
                          fontSize: fontSizeEventNameAndPlace,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(gapBetweenEventAndPlace),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      const Gap(gapAdjustmentPositionNamePlace),
                      Text(
                        eventLocation!,
                        style: const TextStyle(
                          color: charcoal,
                          fontWeight: FontWeight.w600,
                          fontSize: fontSizeEventNameAndPlace,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(gapBetweenViewMoreAndPlace),
                Container(
                  alignment: Alignment.centerRight,
                  child: const Row(
                    children: [
                      Gap(gapViewMore),
                      Text(
                        viewMoreText,
                        style: TextStyle(
                          color: brown,
                          fontWeight: FontWeight.w500,
                          fontSize: fontSizeViewMore,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        : const TodaysEventEmptyWidget();
  }
}
