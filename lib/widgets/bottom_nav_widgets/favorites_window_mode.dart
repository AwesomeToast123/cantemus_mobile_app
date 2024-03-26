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
  final bool isFolder;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                            isWindow: true,
                            mark: fileExtension,
                            size: iconSizeWindow,
                          ),
                  ),
                  Positioned(
                    left: leftPositionedFavorites,
                    top: topPositionedFavorites,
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
                    isWindow: true,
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
                    onPressed: () => dialogBuilder(
                      context,
                      upcomingEventNamePlaceHolder,
                    ),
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
    );
  }
}
