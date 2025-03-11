import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/shared/shared_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SharedItemCard extends StatelessWidget {
  const SharedItemCard({
    required this.eventUuid,
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "Me",
    this.isFolder = false,
    this.fileExtension = ".pdf",
    this.event,
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final String eventUuid;
  final bool isFolder;
  final SharedExtractModel? event;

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
                  builder: (context) => FolderContentScreen(title: title),
                )
                    : MaterialPageRoute(
                  builder: (context) => Container(),
                ),
              ),
              child: Container(
                height: containerHeight,
                width: context.screenWidth,
                decoration: const BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.all(Radius.circular(radiusOfCard)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: sizedBoxStackWidth,
                          height: sizedBoxStackHeight,
                          child: Stack(
                            children: <Widget>[
                              const Positioned(
                                right: positionRightShared,
                                child: CircleAvatar(
                                  backgroundColor: brown,
                                  backgroundImage: AssetImage("images/Pyg.jpg"),
                                ),
                              ),
                              Positioned(
                                left: positionLeftShared,
                                child: CircleAvatar(
                                  backgroundColor: brown,
                                  child: CircleAvatar(
                                    child: isFolder
                                        ? const Icon(
                                      FontAwesomeIcons.solidFolder,
                                    )
                                        : fileTypeIcon(
                                      mark: fileExtension,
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
                                      const TextSpan(text: stringSpacer),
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
