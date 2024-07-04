import 'package:cantemus_mobile/features/events_screen_feature/event_update_screen/update_event_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UpdateEventBody extends StatelessWidget {
  const UpdateEventBody({
    required this.eventId,
    super.key,
  });

  final String eventId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      appBar: AppBar(
        scrolledUnderElevation: shadowElevationValue,
        iconTheme: const IconThemeData(color: grey),
        backgroundColor: gold,
        title: const Text(
          updateEventText,
          style: TextStyle(
            color: grey,
            fontSize: fontSizeHeader,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.rocketchat,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: CircleAvatar(backgroundColor: brown),
          ),
        ],
      ),
      body: UpdateEventContent(
        eventId: eventId,
      ),
    );
  }
}
