import 'package:cantemus_mobile/data/item_card_data.dart';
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
    this.fileExtension = ".pdf",
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final bool isFolder;

  @override
  State<ListItemCard> createState() => _ListItemCardState();
}

class _ListItemCardState extends State<ListItemCard> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: data.data.length,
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              data.data[index].isFolder
                                  ? const Icon(
                                      FontAwesomeIcons.solidFolder,
                                      size: iconSizeItemCard,
                                      color: brown,
                                    )
                                  : someWidget(data.data[index].fileExtension),
                              const Gap(gapFavoriteCardSeparator),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: sizedBoxWidth,
                                    child: Text(
                                      data.data[index].title,
                                      style: const TextStyle(
                                        fontSize: eventNameFont,
                                        color: brown,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(data.data[index].dateModified),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(
                                child: Text(
                                  data.data[index].owner,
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

  Icon someWidget(String mark) {
    switch (mark) {
      case '.pdf':
        return const Icon(
          FontAwesomeIcons.solidFilePdf,
          size: iconSizeItemCard,
          color: brown,
        );
      case '.txt':
        return const Icon(
          FontAwesomeIcons.solidFileLines,
          size: iconSizeItemCard,
          color: brown,
        );
      case 'folder':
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
