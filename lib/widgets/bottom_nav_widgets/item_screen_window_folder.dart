import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ItemScreenWindowFolder extends StatefulWidget {
  const ItemScreenWindowFolder({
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
  State<ItemScreenWindowFolder> createState() => _ItemScreenWindowFolderState();
}

class _ItemScreenWindowFolderState extends State<ItemScreenWindowFolder> {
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
                widget.isFolder
                    ? MaterialPageRoute(
                        builder: (context) =>
                            FolderContentScreen(title: widget.title),
                      )
                    : MaterialPageRoute(
                        builder: (context) => const PdfViewerWidget(),
                      ),
              ),
              child: Center(
                child: widget.isFolder
                    ? const Icon(
                        FontAwesomeIcons.solidFolder,
                        size: iconSizeWindow,
                        color: brown,
                      )
                    : fileTypeIcon(
                        isWindow: true,
                        mark: widget.fileExtension,
                      ),
              ),
            ),
            const Gap(gapWindowBottomSeparator),
            FittedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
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
                            ),
                          ),
                          Text(widget.modified),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(
                        child: Text(
                          widget.owner,
                          style: const TextStyle(
                            color: charcoal,
                            fontSize: eventDescriptionFontWindow,
                            fontWeight: FontWeight.bold,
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
