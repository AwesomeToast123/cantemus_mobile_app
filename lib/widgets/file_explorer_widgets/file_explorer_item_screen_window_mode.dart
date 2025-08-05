import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ItemScreenWindow extends StatefulWidget {
  const ItemScreenWindow({
    required this.eventUuid,
    this.isConnected = false,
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
  final bool isConnected;


  @override
  State<ItemScreenWindow> createState() => _ItemScreenWindowState();
}

class _ItemScreenWindowState extends State<ItemScreenWindow> {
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
                onTap: () => {},
                child: Stack(
                  children: [
                    Center(
                      child: widget.isFolder
                          ? const Icon(
                        FontAwesomeIcons.solidFolder,
                        size: iconSizeWindow,
                        color: brown,
                      )
                          : fileTypeIcon(
                        mark: widget.fileExtension,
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
                      mark: widget.fileExtension,
                      size: iconFileTypeWindowSize,
                    ),
                    const Gap(gapIconSetsWindowSeparator),
                    SizedBox(
                      width: sizeBoxWindowWidth,
                      child: Center(
                        child: Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: fontSizeWindow,
                            color: brown,
                            fontWeight: FontWeight.w500,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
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
                                context.showCustomSnackBar(context, downloadingText);
                              } else {
                                context.showCustomSnackBar(context, downloadFailedText);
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
