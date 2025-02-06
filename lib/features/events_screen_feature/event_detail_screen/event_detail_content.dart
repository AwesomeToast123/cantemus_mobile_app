import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_comment_card.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_detail_header.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_guest_list.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_pieces_list.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventDetailContent extends StatelessWidget {
  const EventDetailContent({
    required this.title,
    required this.description,
    required this.tag,
    required this.comment,
    required this.guest,
    required this.pieces,
    required this.image,
    required this.id,
    required this.eventId,
    super.key,
  });

  final String title;
  final String description;
  final String tag;
  final String comment;
  final String guest;
  final String pieces;
  final String image;
  final String id;
  final String eventId;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              FittedBox(
                child:  EventDetailHeader(
                  description: description,
                  image: image,
                  title: title,
                  id: id,
                  eventId: eventId,
                ),
              ),
              const Gap(gapBetweenHomeScreenWidget),
              SizedBox(
                width: eventGuestWidthSizedBox,
                child: Expanded(
                  child: EventPieces(
                    eventUuid: eventId,
                    title: title,
                    description: description,
                    image: image,
                  ),
                ),
              ),
              const Gap(gapBetweenHomeScreenWidget),
              EventCommentCard(comment: comment, headerTitle: commentText),
              const Gap(gapBetweenHomeScreenWidget),
              SizedBox(
                height: eventGuestHeightSizedBox,
                width: eventGuestWidthSizedBox,
                child: EventGuestList(
                  title: title,
                  headerTitle: guestListText,
                  description: description,
                  image: image,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
