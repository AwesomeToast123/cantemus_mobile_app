import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ListItemCard extends StatefulWidget {
  const ListItemCard({
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "Me",
    this.isFolder = false,
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final bool isFolder;

  @override
  State<ListItemCard> createState() => _ListItemCardState();
}

class _ListItemCardState extends State<ListItemCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: itemCountPlaceHolderValue,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              widget.isFolder
                                  ? const Icon(
                                      FontAwesomeIcons.solidFolder,
                                      size: iconSizeItemCard,
                                      color: brown,
                                    )
                                  : someWidget(0),
                              const Gap(gapFavoriteCardSeparator),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: sizedBoxWidth,
                                    child: Text(
                                      widget.title,
                                      style: const TextStyle(
                                        fontSize: eventNameFont,
                                        color: brown,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(widget.dateModified),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(
                                child: Text(
                                  widget.owner,
                                  style: const TextStyle(
                                    color: charcoal,
                                    fontSize: eventDescriptionFont,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => dialogBuilder(
                                    context, upcomingEventNamePlaceHolder),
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

  Icon someWidget(int mark) {
    switch (mark) {
      case 0:
        return const Icon(
          FontAwesomeIcons.solidFilePdf,
          size: iconSizeItemCard,
          color: brown,
        );
      case 1:
        return const Icon(
          FontAwesomeIcons.solidFileLines,
          size: iconSizeItemCard,
          color: brown,
        );
      case 2:
        return const Icon(
          FontAwesomeIcons.solidFileImage,
          size: iconSizeItemCard,
          color: brown,
        );
      default:
        return const Icon(
          FontAwesomeIcons.solidFileImage,
          size: iconSizeItemCard,
          color: brown,
        );
    }
  }
}
