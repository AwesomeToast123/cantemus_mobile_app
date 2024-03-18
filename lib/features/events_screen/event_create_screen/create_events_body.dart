import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/events_screen/event_create_screen/create_events_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class CreateEventsBody extends StatelessWidget {
  const CreateEventsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      appBar: AppBarWidget(
        headerText: createEventText,
      ),
      body: CreateEventContent(),
    );
  }
}
