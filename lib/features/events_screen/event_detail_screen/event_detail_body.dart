import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/features/events_screen/event_detail_screen/event_detail_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventDetailBody extends StatefulWidget {
  const EventDetailBody({
    required this.title,
    required this.description,
    required this.tag,
    required this.comment,
    required this.guest,
    required this.pieces,
    required this.image,
    super.key,
  });

  @override
  State<EventDetailBody> createState() => _EventDetailBodyState();

  final String title;
  final String description;
  final String tag;
  final String comment;
  final String guest;
  final String pieces;
  final String image;
}

class _EventDetailBodyState extends State<EventDetailBody> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      appBar: AppBar(
        scrolledUnderElevation: shadowElevationValue,
        iconTheme: const IconThemeData(color: grey),
        backgroundColor: gold,
        title: const Text(
          eventsHeaderText,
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
      body: SingleChildScrollView(
        child: EventDetailContent(
          image: widget.image,
          title: widget.title,
          comment: widget.comment,
          description: widget.description,
          guest: widget.guest,
          pieces: widget.pieces,
          tag: widget.tag,
        ),
      ),
    );
  }
}
