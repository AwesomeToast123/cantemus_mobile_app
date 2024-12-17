import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ListItemCardFolder extends StatefulWidget {
  const ListItemCardFolder({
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
  State<ListItemCardFolder> createState() => _ListItemCardFolderState();
}

class _ListItemCardFolderState extends State<ListItemCardFolder> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: gold,
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: data.dataSampleFolder.length,
                itemBuilder: (BuildContext context, int index) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        const Gap(gapFavoriteCardSeparator),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            data.dataSampleFolder[index].isFolder
                                ? MaterialPageRoute(
                                    builder: (context) => FolderContentScreen(
                                      title: data.dataSampleFolder[index].title,
                                    ),
                                  )
                                : MaterialPageRoute(
                                    builder: (context) => Container(),
                                  ),
                          ),
                          child: Container(
                            height: containerHeight,
                            decoration: const BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.all(
                                  Radius.circular(radiusOfCard)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    const Gap(gapFavoriteCardSeparator),
                                    data.dataSampleFolder[index].isFolder
                                        ? const Icon(
                                            FontAwesomeIcons.solidFolder,
                                            size: iconSizeItemCard,
                                            color: brown,
                                          )
                                        : fileTypeIcon(
                                            mark: widget.fileExtension,
                                            size: iconSizeItemCard),
                                    const Gap(gapFavoriteCardSeparator),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: sizedBoxWidth,
                                          child: Text(
                                            data.dataSampleFolder[index].title,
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
                                            const Gap(gapFavoriteCardSeparator),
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
                                                    text: data.data[index]
                                                        .dateModified,
                                                  )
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
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
