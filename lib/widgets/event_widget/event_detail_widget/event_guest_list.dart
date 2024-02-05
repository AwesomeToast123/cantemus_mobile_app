import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/event_widget/event_detail_widget/event_detail_header_card.dart';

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
        const Padding(
          padding: EdgeInsets.all(paddingGuestListCard),
          child: Row(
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
        ),
        const Divider(color: formGrey),
      ],
    );
  }
}
