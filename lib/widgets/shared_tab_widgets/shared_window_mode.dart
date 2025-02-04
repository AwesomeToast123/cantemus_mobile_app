import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SharedWindowMode extends StatelessWidget {
  const SharedWindowMode({
    this.owner = ownerPlaceHolder,
    this.title = upcomingEventNamePlaceHolder,
    required this.eventUuid,
    this.modified = placeHolderDate,
    this.isFolder = true,
    this.fileExtension = ".pdf",
    this.isPortrait = true,
    super.key,
  });

  final String owner;
  final String title;
  final String modified;
  final String fileExtension;
  final bool isFolder;
  final bool isPortrait;
  final String eventUuid;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      //height: sizedBoxWidthWindow,
      //width: sizedBoxHeightWindow,
      child: Card(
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
                        builder: (context) =>
                            FolderContentScreen(title: title),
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
                      left: leftPositionedFavoritesSingle,
                      top: topPositionedFavoritesSingle,
                      child: CircleAvatar(
                        radius: radiusCircleWindow,
                        backgroundColor:
                        Colors.black.withOpacity(opacityIconsWindowValue),
                        child: const Icon(
                          FontAwesomeIcons.userGroup,
                          color: boldGray,
                          size: iconSetsWindowSize,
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
                          builder: (context) => const DialogShareWidget(
                            title: upcomingEventNamePlaceHolder,
                            eventUuid: '',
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
