import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_create_screen/create_events_body.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_list_screen/events_list_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EventList extends StatelessWidget {
  const EventList({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EventsScreen(eventResult: eventResult),
      floatingActionButton: const FloatingActionButtonWidget(
        icon: FontAwesomeIcons.squarePlus,
        function: CreateEventsBody(),
        innerColor: gold,
      ),
    );
  }
}

