import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:cantemus_mobile/widgets/event_widgets/sub_widgets/upcoming_events_card_display.dart';
import 'package:cantemus_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/header_card.dart';

class EventHistoryWidgets extends StatefulWidget {
  const EventHistoryWidgets({super.key});

  @override
  State<EventHistoryWidgets> createState() => _EventHistoryWidgetsState();
}

class _EventHistoryWidgetsState extends State<EventHistoryWidgets> {
  final bool isEmpty = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        children: [
          HeaderCardWidget(
            title: eventsHistoryText,
            navigateScreen: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EventsScreenConnector(),
              ),
            ),
          ),
          isEmpty ? const EmptyWidget() : const UpcomingEventsCardDisplay(),
        ],
      ),
    );
  }
}
