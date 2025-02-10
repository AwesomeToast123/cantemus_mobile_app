import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class FileExplorerListCard extends StatelessWidget {
  const FileExplorerListCard({
    required this.eventUuid,
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "Me",
    this.isFolder = false,
    this.fileExtension = ".pdf",
    this.eventTitle = "wae?",
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final bool isFolder;
  final String eventTitle;
  final String eventUuid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: FittedBox(
        fit: BoxFit.fitWidth,
        child:     Column(
          children: [
            const Gap(gapFavoriteCardSeparator),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                isFolder
                    ? MaterialPageRoute(
                  builder: (context) => FolderContentScreen(title: title),
                )
                    : MaterialPageRoute(
                  builder: (context) => Container(),
                ),
              ),
              child: Container(
                height: containerHeight,
                decoration: const BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.all(Radius.circular(radiusOfCard)),
                ),
                child: Row(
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
                                eventTitle,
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
                                    text: addedAtText,
                                    children: [
                                      const TextSpan(
                                        text: stringSpacer,
                                      ),
                                      TextSpan(
                                        text: context
                                            .cutDate(dateModified.toString()),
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
                    const Gap(
                        gapItemListCardSeparator * gapItemFileExplorerMultiplier),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) =>  DialogShareWidget(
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
