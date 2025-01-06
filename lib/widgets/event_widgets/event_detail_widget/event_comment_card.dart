import 'package:cantemus_mobile/extension/extension_events.dart';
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
        EventHeaderCard(title: headerTitle.isEmpty ? headerTitle : commentText),
        Container(
          padding: const EdgeInsets.all(paddingCommentCard),
          height: commentHeight,
          width: context.screenWidth,
          decoration: const BoxDecoration(
            color: white,
          ),
          child: Text(
            comment.isEmpty ? comment : commentPlaceHolder,
            style: const TextStyle(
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
