import 'package:cantemus_mobile/features/events_screen_feature/event_detail_screen/event_detail_body.dart';
import 'package:flutter/material.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({
    required this.title,
    required this.description,
    required this.tag,
    required this.comment,
    required this.guest,
    required this.pieces,
    required this.image,
    required this.eventId,
    required this.uuid,
    super.key,
  });

  final String title;
  final String description;
  final String tag;
  final String comment;
  final String guest;
  final String pieces;
  final String image;
  final String eventId;
  final String uuid;
  
  @override
  Widget build(BuildContext context) {
    return EventDetailBody(
      title: title,
      description: description,
      eventId: eventId,
      tag: tag,
      comment: comment,
      guest: guest,
      pieces: pieces,
      image: image,
      id: uuid,
    );
  }
}
