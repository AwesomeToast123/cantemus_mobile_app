import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesItemCard extends StatelessWidget {
  const FavoritesItemCard({
    required this.eventUuid,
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
  final String eventUuid;
  final bool isFolder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: FittedBox(
        child: Column(
          children: [
            const Gap(gapFavoriteCardSeparator),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                isFolder
                    ? MaterialPageRoute(
                  builder: (context) => FolderContentScreen(
                    title: title,
                  ),
                )
                    : MaterialPageRoute(builder: (context) => Container()),
              ),
              child: Container(
                height: containerHeight,
                width: context.screenWidth,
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
                        isFolder
                            ? const Icon(
                          FontAwesomeIcons.solidFolder,
                          size: iconSizeItemCard,
                          color: brown,
                        )
                            : fileTypeIcon(
                          mark: fileExtension,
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
                                title,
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
                                    text: dateAddedAtText,
                                    children: [
                                      const TextSpan(
                                        text: stringSpacer,
                                      ),
                                      TextSpan(
                                        text: context.cutDate(
                                          dateModified.toString(),
                                        ),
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
