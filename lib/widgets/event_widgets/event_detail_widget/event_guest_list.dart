import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_detail_header_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventGuestList extends StatelessWidget {
  const EventGuestList({
    required this.title,
    required this.image,
    required this.description,
    required this.headerTitle,
    super.key,
  });

  final String title;
  final String headerTitle;
  final String image;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EventHeaderCard(title: headerTitle),
        Expanded(
          child: ListView.builder(
            physics:  const NeverScrollableScrollPhysics(),
            reverse: true,
            itemCount: itemCountHolder,
            itemBuilder: (context, index) {
              return Container(
                decoration: const BoxDecoration(color: white),
                padding: const EdgeInsets.all(paddingGuestListCard),
                child: const Row(
                  children: [
                    CircleAvatar(backgroundColor: brown),
                    Gap(gapFavoriteCardSeparator),
                    SizedBox(
                      width: sizedBoxWidth,
                      child: Text(
                        upcomingEventNamePlaceHolder,
                        style: TextStyle(
                          fontSize: eventNameFont,
                          color: grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
