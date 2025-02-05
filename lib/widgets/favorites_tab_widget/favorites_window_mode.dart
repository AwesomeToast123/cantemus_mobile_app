import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesWindowMode extends StatelessWidget {
  const FavoritesWindowMode({
    required this.eventUuid,
    this.owner = ownerPlaceHolder,
    this.title = upcomingEventNamePlaceHolder,
    this.modified = placeHolderDate,
    this.isFolder = true,
    this.fileExtension = ".pdf",
    super.key,
  });

  final String owner;
  final String title;
  final String modified;
  final String fileExtension;
  final String eventUuid;
  final bool isFolder;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child:  Card(
        color: white,
        child: Padding(
          padding: const EdgeInsets.all(paddingWindow),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Gap(gapWindowTopSeparator),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  isFolder
                      ? MaterialPageRoute(
                    builder: (context) => FolderContentScreen(title: title),
                  )
                      : MaterialPageRoute(
                    builder: (context) => const PdfViewerWidget(),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: isFolder
                          ? const Icon(
                        FontAwesomeIcons.solidFolder,
                        size: iconSizeWindow,
                        color: brown,
                      )
                          : fileTypeIcon(
                        mark: fileExtension,
                        size: iconSizeWindow,
                      ),
                    ),
                    Positioned(
                      left: leftPositionedFavoritesGroup,
                      top: topPositionedFavoritesGroup,
                      child: Container(
                        width: widthFavoritesWindowIcons,
                        height: heightFavoritesWindowIcons,
                        decoration: BoxDecoration(
                          color:
                          Colors.black.withOpacity(opacityIconsWindowValue),
                          borderRadius:
                          BorderRadius.circular(circularIconsWindowValue),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(
                              FontAwesomeIcons.solidStar,
                              color: boldGray,
                              size: iconSetsWindowSize,
                            ),
                            Icon(
                              FontAwesomeIcons.userGroup,
                              color: boldGray,
                              size: iconSetsWindowSize,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(gapWindowBottomSeparator),
              Center(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    fileTypeIcon(
                      mark: fileExtension,
                      size: iconFileTypeWindowSize,
                    ),
                    const Gap(gapIconSetsWindowSeparator),
                    SizedBox(
                      width: sizeBoxWindowWidth,
                      child: Center(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: fontSizeWindow,
                            color: brown,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
