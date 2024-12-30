import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_header_tags.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EventDetailTagList extends StatefulWidget {
  const EventDetailTagList({
    required this.tagsCount,
    required this.tagName,
    super.key,
  });

  final int tagsCount;
  final String tagName;

  @override
  State<EventDetailTagList> createState() => _EventDetailTagListState();
}

class _EventDetailTagListState extends State<EventDetailTagList> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.screenWidth,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.tagsCount,
        itemBuilder: (context, index) {
          return Row(
            children: [
              EventHeaderTags(tagName: widget.tagName),
              const Gap(gapSpacingTags),
            ],
          );
        },
      ),
    );
  }
}
