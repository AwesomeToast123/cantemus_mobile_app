import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class FileExplorerListCard extends StatefulWidget {
  const FileExplorerListCard({
    required this.eventUuid,
    this.isConnected = false,
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "00000000-0000-0000-0000-000000000000",
    this.isFolder = false,
    this.fileExtension = ".pdf",
    this.name = "Name",
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final String name;
  final bool isFolder;
  final bool isConnected;
  final String eventUuid;

  @override
  State<FileExplorerListCard> createState() => _FileExplorerListCardState();
}

class _FileExplorerListCardState extends State<FileExplorerListCard> {
  bool isClicked = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Flexible(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    widget.isFolder
                        ? MaterialPageRoute(
                            builder: (context) =>
                                FolderContentScreen(title: widget.title),
                          )
                        : MaterialPageRoute(
                            builder: (context) => Container(),
                          ),
                  ),
                  child: Container(
                    height: containerHeight,
                    decoration: const BoxDecoration(
                      color: white,
                      borderRadius:
                          BorderRadius.all(Radius.circular(radiusOfCard)),
                    ),
                    child: Row(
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
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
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
                                        text: nameOfAddText,
                                        children: [
                                          const TextSpan(text: stringSpacer),
                                          TextSpan(text: widget.name),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Gap(gapItemListCardSeparator *
                            gapItemFileExplorerMultiplier),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () async {
                                await ApiService().favoriteApi.addFavorite();
                                setState(() {
                                  isClicked = !isClicked;
                                });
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
                            PopupMenuButton(
                              color: white,
                              icon: const Icon(
                                FontAwesomeIcons.ellipsisVertical,
                                color: brown,
                              ),
                              itemBuilder: (BuildContext context) {
                                return [
                                  PopupMenuItem(
                                    child: const Text(downloadText),
                                    onTap: () async {
                                      if (widget.isConnected) {
                                        final snackBarDownload = SnackBar(
                                          content: const Text(
                                            downloadingText,
                                            style: TextStyle(color: white),
                                          ),
                                          action: SnackBarAction(
                                            label: undoText,
                                            onPressed: () {},
                                          ),
                                        );
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBarDownload);
                                      } else {
                                        final snackBarDownload = SnackBar(
                                          content: const Text(
                                            downloadFailedText,
                                            style: TextStyle(color: white),
                                          ),
                                          action: SnackBarAction(
                                            label: undoText,
                                            onPressed: () {},
                                          ),
                                        );
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBarDownload);
                                      }
                                    },
                                  ),
                                  PopupMenuItem(
                                    child: const Text(shareDialogString),
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => DialogShareWidget(
                                          title: widget.title,
                                          eventUuid: widget.eventUuid,
                                        ),
                                      );
                                    },
                                  ),
                                ];
                              },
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
        ),
      ),
    );
  }
}
