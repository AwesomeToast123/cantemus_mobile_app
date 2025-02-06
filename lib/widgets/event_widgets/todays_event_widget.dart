
import 'package:cantemus_mobile/features/events_screen_feature/event_detail_screen/event_detail_content.dart';
import 'package:cantemus_mobile/widgets/event_widgets/todays_event_empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class TodaysEventWidget extends StatelessWidget {
  const TodaysEventWidget({
    required this.isEmpty,
    required this.isHome,
    this.eventTitle,
    this.eventLocation,
    this.eventId,
    this.guest,
    this.comment,
    this.pieces,
    this.description,
    this.tag,
    this.image,
    super.key,
  });

  final bool isEmpty;
  final bool isHome;
  final String? eventTitle;
  final String? eventLocation;
  final String? eventId;
  final String? guest;
  final String? comment;
  final String? pieces;
  final String? description;
  final String? tag;
  final String? image;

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
                fontSize: titleFontHeader,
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
                    fontSize:fontSizeEventNameAndPlace,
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
                isHome == true ? InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EventDetailContent(
                          title: eventTitle.toString(),
                          description: description.toString(),
                          tag: tag.toString(),
                          comment: comment.toString(),
                          guest: guest.toString(),
                          pieces: pieces.toString(),
                          image: image.toString(),
                          id: eventId.toString(),
                          eventId: eventId.toString(),
                        ),
                      ),
                    );
                  },
                  child: FittedBox(
                    child: Container(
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
                  ),
                ) : Container(),
              ],
            ),
          )
        : const TodaysEventEmptyWidget();
   }
}
