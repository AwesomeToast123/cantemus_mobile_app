import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class FavoriteItemCardFolder extends StatefulWidget {
  const FavoriteItemCardFolder({
    required this.eventUuid,
    super.key,
  });

  final String eventUuid;

  @override
  State<FavoriteItemCardFolder> createState() => _FavoriteItemCardFolderState();
}

class _FavoriteItemCardFolderState extends State<FavoriteItemCardFolder> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const FavoriteItemCardHeader(
            textStart: nameItemHeader,
            textEnd: ownerItemHeader,
          ),
          SizedBox(
            width: sizedBoxWidthToggle,
            height: sizedBoxHeightToggle,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: placeholderItemCountFolder,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    const Gap(gapFavoriteCardSeparator),
                    Container(
                      height: containerHeight,
                      decoration: const BoxDecoration(
                        color: white,
                        borderRadius:
                            BorderRadius.all(Radius.circular(radiusOfCard)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.solidFolder,
                                color: brown,
                                size: folderIconSize,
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
                                        fontSize: eventNameFont,
                                        color: brown,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(placeHolderDate),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const SizedBox(
                                child: Text(
                                  ownerPlaceHolder,
                                  style: TextStyle(
                                    color: charcoal,
                                    fontSize: eventDescriptionFont,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                         DialogShareWidget(
                                      title: upcomingEventNamePlaceHolder,
                                          eventUuid: widget.eventUuid,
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
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
