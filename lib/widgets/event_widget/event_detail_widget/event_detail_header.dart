import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/event_widget/event_detail_widget/event_tag_chip.dart';

class EventDetailHeader extends StatelessWidget {
  const EventDetailHeader({
    required this.description,
    required this.image,
    required this.title,
    super.key,
  });

  final String image;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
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
          padding: const EdgeInsets.only(right: paddingTitleRight),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: brown,
                  fontWeight: FontWeight.bold,
                  fontSize: titleHeaderEventDetail,
                ),
              ),
              const EventTagChip(tagName: tagTextPlaceHolder),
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
                  description,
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
