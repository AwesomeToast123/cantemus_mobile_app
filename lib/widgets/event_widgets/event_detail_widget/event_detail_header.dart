import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_update_screen/update_event_body.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_connector.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_tag_chip.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventDetailHeader extends StatefulWidget {
  const EventDetailHeader({
    required this.description,
    required this.image,
    required this.title,
    required this.id,
    required this.eventId,
    super.key,
  });

  final String image;
  final String title;
  final String description;
  final String id;
  final String eventId;

  @override
  State<EventDetailHeader> createState() => _EventDetailHeaderState();
}

class _EventDetailHeaderState extends State<EventDetailHeader> {
  bool isClicked = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: imageHeight,
          decoration: const BoxDecoration(
            borderRadius:
                BorderRadius.all(Radius.circular(radiusCircularImageDetail)),
            color: white,
            image: DecorationImage(
              image: NetworkImage(imagePlaceHolder),
              fit: BoxFit.fill,
            ),
          ),
          child: null,
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: paddingTitleRight,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                      fontSize: titleHeaderEventDetail,
                    ),
                  ),
                  const EventTagChip(tagName: tagTextPlaceHolder),
                ],
              ),
              const Gap(gapEventDetailHeaderSeparator),
              IconButton(
                onPressed: () async {
                  await ApiService()
                      .eventApi
                      .deleteEvent(eventId: widget.eventId);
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
                      builder: (context) =>
                          UpdateEventBody(eventId: widget.eventId),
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
                        incorrectEmailAndPassword,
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
          ),
        ),
        Container(
          padding: const EdgeInsets.all(paddingBiography),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                biographyText,
                style: TextStyle(
                  color: brown,
                  fontSize: fontSizeBiography,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Gap(eventDetailGap),
              Padding(
                padding: const EdgeInsets.only(left: paddingBiographyLeft),
                child: Text(
                  widget.description,
                  style: const TextStyle(
                    color: charcoal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
