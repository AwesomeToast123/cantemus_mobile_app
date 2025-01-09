import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_detail_screen/event_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class UpcomingEventsCardDisplay extends StatefulWidget {
  const UpcomingEventsCardDisplay({
    this.eventTitle,
    this.eventDescription,
    this.eventTag,
    this.eventComment,
    this.eventGuest,
    this.eventPieces,
    this.eventImage,
    this.eventBegins,
    this.eventId,
    this.eventUuid,
    super.key,
  });

  final String? eventTitle;
  final String? eventDescription;
  final String? eventTag;
  final String? eventComment;
  final String? eventGuest;
  final String? eventPieces;
  final String? eventImage;
  final String? eventBegins;
  final String? eventId;
  final String? eventUuid;

  @override
  State<UpcomingEventsCardDisplay> createState() =>
      _UpcomingEventsCardDisplayState();
}

class _UpcomingEventsCardDisplayState extends State<UpcomingEventsCardDisplay> {
  @override
  Widget build(BuildContext context) {
    String? cutDate = "Date Posted:" + widget.eventBegins!.substring(0, 10);

    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCountPlaceHolder,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EventDetailScreen(
                  title: widget.eventTitle ?? placeHolderTitle,
                  description: widget.eventDescription ?? placeHolderLorem,
                  tag: widget.eventTag ?? tagTextPlaceHolder,
                  comment: widget.eventComment ?? placeHolderComment,
                  guest: widget.eventGuest ?? placeHolderGuest,
                  pieces: widget.eventPieces ?? placeHolderPieces,
                  image: widget.eventImage ?? imagePlaceHolder,
                  eventId: widget.eventId ?? blankText,
                  uuid: widget.eventUuid ?? blankText,
                ),
              ),
            ),
            child: Container(
              height: containerHeight,
              decoration: const BoxDecoration(color: white),
              child: Padding(
                padding: const EdgeInsets.all(paddingUpcomingEvents),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    FittedBox(
                      alignment: Alignment.centerRight,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: sizedBoxWidth,
                            child: Text(
                              widget.eventTitle ?? upcomingEventNamePlaceHolder,
                              style: const TextStyle(
                                fontSize: eventNameFont,
                                color: brown,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            eventBeginsText +
                                stringSpacer +
                                context.cutDate(widget.eventBegins.toString()),
                          ),
                        ],
                      ),
                    ),
                    FittedBox(
                      alignment: Alignment.center,
                      fit: BoxFit.fitWidth,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width:
                                context.screenWidth * mediaQueryMultiplierWidth,
                            child: const Text(
                              placeHolderDescription,
                              style: TextStyle(
                                color: boldGray,
                                fontSize: eventDescriptionFont,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
