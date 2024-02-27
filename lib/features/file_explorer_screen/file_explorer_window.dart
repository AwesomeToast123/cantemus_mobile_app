import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/share_dialog_widget.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_footer.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FileExplorerScreenWindow extends StatefulWidget {
  const FileExplorerScreenWindow({super.key});

  @override
  State<FileExplorerScreenWindow> createState() =>
      _FileExplorerScreenWindowState();
}

class _FileExplorerScreenWindowState extends State<FileExplorerScreenWindow> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: windowCrossAxisSpacing,
        mainAxisSpacing: windowMainAxisSpacing,
        crossAxisCount: windowCrossAxisCount,
      ),
      itemCount: itemCountPlaceHolderValue,
      itemBuilder: (context, index) {
        return SizedBox(
          height: sizedBoxWidthWindow,
          width: sizedBoxHeightWindow,
          child: Card(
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
                    child: const Center(
                      child: Icon(
                        FontAwesomeIcons.solidFileImage,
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
                        const Row(
                          children: [
                            Gap(gapFavoriteCardSeparator),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: sizedBoxWidth,
                                  child: Text(
                                    upcomingEventNamePlaceHolder,
                                    style: TextStyle(
                                      fontSize: eventNameFont,
                                      color: brown,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(placeHolderDate),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              child: Text(
                                ownerPlaceHolder,
                                style: TextStyle(
                                  color: charcoal,
                                  fontSize: eventDescriptionFont,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => _dialogBuilder(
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
          ),
        );
      },
    );
  }

  Future<void> _dialogBuilder(BuildContext context, String title) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: white,
          surfaceTintColor: Colors.transparent,
          title: Text(
            '$shareDialogString' '$title',
            style: const TextStyle(
              color: brown,
              fontWeight: FontWeight.w500,
              height: 2,
            ),
          ),
          content: const ScreenBodyDialogWidget(),
          actions: const <Widget>[
            DialogFooter(),
          ],
        );
      },
    );
  }
}
