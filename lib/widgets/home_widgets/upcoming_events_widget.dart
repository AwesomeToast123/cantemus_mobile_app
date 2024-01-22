import 'package:flutter/material.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/widgets/home_widgets/sub_widgets/header_card.dart';
import 'package:opalit_mobile/widgets/home_widgets/sub_widgets/upcoming_events_card_display.dart';

class UpcomingEventsWidget extends StatefulWidget {
  const UpcomingEventsWidget({super.key});

  @override
  State<UpcomingEventsWidget> createState() => _UpcomingEventsWidgetState();
}

class _UpcomingEventsWidgetState extends State<UpcomingEventsWidget> {
  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        HeaderCardWidget(title: upcomingEventsText),
        UpcomingEventsCardDisplay(),
      ],
    );
  }
}
