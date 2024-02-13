import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/events_screen/event_detail_screen/event_detail_body.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({
    required this.title,
    required this.description,
    required this.tag,
    required this.comment,
    required this.guest,
    required this.pieces,
    required this.image,
    super.key,
  });

  final String title;
  final String description;
  final String tag;
  final String comment;
  final String guest;
  final String pieces;
  final String image;

  @override
  Widget build(BuildContext context) {
    return EventDetailBody(
      title: title,
      description: description,
      tag: tag,
      comment: comment,
      guest: guest,
      pieces: pieces,
      image: image,
    );
  }
}
