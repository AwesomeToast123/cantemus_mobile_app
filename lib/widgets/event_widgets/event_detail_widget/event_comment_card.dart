import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_detail_header_card.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventCommentCard extends StatelessWidget {
  const EventCommentCard({
    required this.comment,
    required this.headerTitle,
    super.key,
  });

  final String comment;
  final String headerTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EventHeaderCard(title: commentText),
        Container(
          padding: const EdgeInsets.all(paddingCommentCard),
          height: commentHeight,
          decoration: const BoxDecoration(
            color: white,
          ),
          child: const Text(
            commentPlaceHolder,
            style: TextStyle(
              color: grey,
              fontSize: commentFontSize,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
