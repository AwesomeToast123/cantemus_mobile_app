import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_update_screen/update_event_body.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EventHeaderButtons extends StatefulWidget {
  const EventHeaderButtons({
    required this.eventId,
    super.key,
  });

  final String eventId;

  @override
  State<EventHeaderButtons> createState() => _EventHeaderButtonsState();
}

class _EventHeaderButtonsState extends State<EventHeaderButtons> {
  bool isClicked = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () async {
            await ApiService().eventApi.deleteEvent(eventId: widget.eventId);
            Navigator.pop(context);
          },
          icon: const FaIcon(
            FontAwesomeIcons.trash,
            size: iconSizeEventHeader,
          ),
        ),
        IconButton(
          onPressed: () async {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UpdateEventBody(eventId: widget.eventId),
              ),
            );
          },
          icon: const FaIcon(
            FontAwesomeIcons.arrowsRotate,
            size: iconSizeEventHeader,
          ),
        ),
        IconButton(
          onPressed: () async {
            setState(() {
              isClicked = !isClicked;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  addedToFavoritesText,
                  style: TextStyle(color: white),
                ),
                backgroundColor: brown,
              ),
            );
          },
          icon: isClicked == true
              ? const FaIcon(
                  FontAwesomeIcons.star,
                  size: iconSizeEventHeader,
                )
              : const FaIcon(
                  FontAwesomeIcons.solidStar,
                  size: iconSizeEventHeader,
                ),
        ),
      ],
    );
  }
}
