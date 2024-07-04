import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_display/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SharedItemCard extends StatefulWidget {
  const SharedItemCard({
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
  State<SharedItemCard> createState() => _SharedItemCardState();
}

class _SharedItemCardState extends State<SharedItemCard> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    var isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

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
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        data.data[index].isFolder
                            ? MaterialPageRoute(
                                builder: (context) => FolderContentScreen(
                                  title: data.data[index].title,
                                ),
                              )
                            : MaterialPageRoute(
                                builder: (context) => Container(),
                              ),
                      ),
                      child: Container(
                        width: isPortrait
                            ? sizedBoxContainerWidthPortrait
                            : sizedBoxContainerWidthLandscape,
                        height: containerHeight,
                        decoration: const BoxDecoration(
                          color: white,
                          borderRadius:
                              BorderRadius.all(Radius.circular(radiusOfCard)),
                        ),
                        child: Row(
                          mainAxisAlignment: isPortrait
                              ? MainAxisAlignment.spaceAround
                              : MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).orientation ==
                                          Orientation.portrait
                                      ? sizedBoxStackWidth
                                      : sizedBoxStackHeightLandscape,
                                  height: sizedBoxStackHeight,
                                  child: Stack(
                                    children: <Widget>[
                                      const Positioned(
                                        right: positionRightShared,
                                        child: CircleAvatar(
                                          backgroundColor: brown,
                                          backgroundImage:
                                              AssetImage("images/Pyg.jpg"),
                                        ),
                                      ),
                                      Positioned(
                                        left: positionLeftShared,
                                        child: CircleAvatar(
                                          backgroundColor: brown,
                                          child: CircleAvatar(
                                            child: data.data[index].isFolder
                                                ? const Icon(
                                                    FontAwesomeIcons
                                                        .solidFolder,
                                                  )
                                                : fileTypeIcon(
                                                    mark: data.data[index]
                                                        .fileExtension,
                                                    size: iconDefaultSize,
                                                    color: white,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
                                            text: sharedHeaderText,
                                            children: [
                                              TextSpan(
                                                text: data
                                                    .data[index].dateModified,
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
