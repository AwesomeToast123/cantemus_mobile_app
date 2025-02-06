import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventPieces extends StatelessWidget {
  const EventPieces({
    required this.title,
    required this.eventUuid,
    required this.description,
    required this.image,
    super.key,
  });

  final String title;
  final String description;
  final String image;
  final String eventUuid;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          piecesToBePlayedText,
          style: TextStyle(
            color: brown,
            fontWeight: FontWeight.bold,
            fontSize: titleHeaderEventDetailPiece,
          ),
        ),
        ListView.builder(
            itemCount: itemCountHolder,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            reverse: true,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  const Gap(gapFavoriteCardSeparator),
                  SizedBox(
                    height: containerHeight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: brown,
                              maxRadius: circularRadiusPiece,
                            ),
                            Gap(gapFavoriteCardSeparator),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: sizedBoxWidth,
                                  child: Text(
                                    upcomingEventNamePlaceHolder,
                                    style: TextStyle(
                                      fontSize: fontSizeNamePiece,
                                      color: brown,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  pieceDescriptionPlaceHolder,
                                  style: TextStyle(
                                    color: charcoal,
                                    fontWeight: FontWeight.w700,
                                    fontSize: fontSizeDescriptionPiece,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => DialogShareWidget(
                                title: upcomingEventNamePlaceHolder,
                                eventUuid: eventUuid,
                              ),
                            );
                          },
                          icon: const Icon(
                            FontAwesomeIcons.ellipsisVertical,
                            color: brown,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
      ],
    );
  }
}
