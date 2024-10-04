import 'package:cantemus_mobile/features/folder_content_screen/folder_content_display/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesItemCard extends StatefulWidget {
  const FavoritesItemCard({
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
  State<FavoritesItemCard> createState() => _FavoritesItemCardState();
}

class _FavoritesItemCardState extends State<FavoritesItemCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          const Gap(gapFavoriteCardSeparator),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              widget.isFolder
                  ? MaterialPageRoute(
                      builder: (context) => FolderContentScreen(
                        title: widget.title,
                      ),
                    )
                  : MaterialPageRoute(builder: (context) => Container()),
            ),
            child: Container(
              height: containerHeight,
              decoration: const BoxDecoration(
                color: white,
                borderRadius: BorderRadius.all(
                  Radius.circular(radiusOfCard),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Gap(gapFavoriteCardSeparator),
                      widget.isFolder
                          ? const Icon(
                              FontAwesomeIcons.solidFolder,
                              size: iconSizeItemCard,
                              color: brown,
                            )
                          : fileTypeIcon(
                              mark: widget.fileExtension,
                              size: iconSizeItemCard,
                            ),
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
                          Row(
                            children: [
                              const Icon(
                                FontAwesomeIcons.solidStar,
                                color: brown,
                                size: iconSizeModified,
                              ),
                              const Icon(
                                FontAwesomeIcons.solidUser,
                                color: brown,
                                size: iconSizeModified,
                              ),
                              const Gap(gapModifiedSeparatorIcon),
                              RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: eventNameFont,
                                    color: brown,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  text: modifiedText,
                                  children: [
                                    TextSpan(
                                      text: widget.dateModified,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Gap(gapItemListCardSeparator),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => const DialogShareWidget(
                                title: upcomingEventNamePlaceHolder),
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
          ),
        ],
      ),
    );
  }
}
