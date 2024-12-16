import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/pdf_viewer_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesScreenWindowFolder extends StatefulWidget {
  const FavoritesScreenWindowFolder({
    required this.eventUuid,
    super.key,
  });

  final String eventUuid;

  @override
  State<FavoritesScreenWindowFolder> createState() =>
      _FavoritesScreenWindowFolderState();
}

class _FavoritesScreenWindowFolderState
    extends State<FavoritesScreenWindowFolder> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: windowCrossAxisSpacing,
        mainAxisSpacing: windowMainAxisSpacing,
        crossAxisCount: windowCrossAxisCount,
      ),
      itemCount: windowItemCount,
      itemBuilder: (context, index) {
        return SizedBox(
          height: sizedBoxWidthWindow,
          width: sizedBoxHeightWindow,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(paddingWindow),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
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
                        FontAwesomeIcons.solidFolder,
                        size: iconSizeWindow,
                        color: brown,
                      ),
                    ),
                  ),
                  const Gap(gapWindowBottomSeparator),
                  FittedBox(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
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
}
