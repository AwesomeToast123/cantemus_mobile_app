import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:cantemus_mobile/widgets/event_widgets/sub_widgets/upcoming_events_card_display.dart';
import 'package:cantemus_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/header_card.dart';

class UpcomingEventsWidget extends StatefulWidget {
  const UpcomingEventsWidget({
    required this.isHome,
    this.eventDetails,
    super.key,
  });

  @override
  State<UpcomingEventsWidget> createState() => _UpcomingEventsWidgetState();

  final EventExtractModel? eventDetails;
  final bool isHome;
}

class _UpcomingEventsWidgetState extends State<UpcomingEventsWidget> {
  late bool isEmpty;

  @override
  Widget build(BuildContext context) {
    setState(() {
        if (widget.eventDetails == null) {
          isEmpty = true;
        } else {
          isEmpty = false;
        }
      },
    );

    return Material(
      child: Column(
        children: [
          HeaderCardWidget(
            title: upcomingEventsText,
            navigateScreen: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EventsScreenConnector(),
              ),
            ),
          ),
          isEmpty
              ? const EmptyWidget()
              : UpcomingEventsCardDisplay(
                  eventTitle: widget.eventDetails!.eventTitle,
                  eventComment: widget.eventDetails!.eventComment,
                  eventDescription: widget.eventDetails!.eventLocation,
                  eventImage: widget.eventDetails!.uriImage,
                  eventBegins: widget.eventDetails!.beginAtEvent,
                  eventId: widget.eventDetails!.uuid,
                ),
           ],
       ),
    );
  }
}
