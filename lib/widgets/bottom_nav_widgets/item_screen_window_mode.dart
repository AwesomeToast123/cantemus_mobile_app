import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ItemScreenWindow extends StatefulWidget {
  const ItemScreenWindow({
    this.owner = ownerPlaceHolder,
    this.title = upcomingEventNamePlaceHolder,
    this.modified = placeHolderDate,
    this.isFolder = true,
    super.key,
  });

  final String owner;
  final String title;
  final String modified;
  final bool isFolder;

  @override
  State<ItemScreenWindow> createState() => _ItemScreenWindowState();
}

class _ItemScreenWindowState extends State<ItemScreenWindow> {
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
                MaterialPageRoute(
                  builder: (context) => const PdfViewerWidget(),
                ),
              ),
              child: Center(
                child: Icon(
                  widget.isFolder
                      ? FontAwesomeIcons.solidFolder
                      : FontAwesomeIcons.solidFileImage,
                  size: iconSizeWindow,
                  color: brown,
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
                            fontSize: eventDescriptionFont,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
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
          ],
        ),
      ),
    );
  }

  Icon someWidget(int mark) {
    switch (mark) {
      case 0:
        return const Icon(
          FontAwesomeIcons.solidFilePdf,
          size: iconSizeItemCard,
          color: brown,
        );
      case 1:
        return const Icon(
          FontAwesomeIcons.solidFileLines,
          size: iconSizeItemCard,
          color: brown,
        );
      case 2:
        return const Icon(
          FontAwesomeIcons.solidFileImage,
          size: iconSizeItemCard,
          color: brown,
        );
      default:
        return const Icon(
          FontAwesomeIcons.solidFileImage,
          size: iconSizeItemCard,
          color: brown,
        );
    }
  }
}
