import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_display/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/icon_file_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ListItemCard extends StatelessWidget {
  const ListItemCard({
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "Me",
    this.isFolder = false,
    this.fileExtension = ".pdf",
    this.eventResult,
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final bool isFolder;
  final Async<List<EventExtractModel>>? eventResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: eventResult?.when(
        (data) {
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return SizedBox(
                height: 1000,
                child: Column(
                  children: [
                    const Gap(gapFavoriteCardSeparator),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        isFolder
                            ? MaterialPageRoute(
                                builder: (context) => FolderContentScreen(
                                  title: data[index].eventTitle,
                                ),
                              )
                            : MaterialPageRoute(
                                builder: (context) => Container(),
                              ),
                      ),
                      child: Container(
                        height: containerHeight,
                        decoration: const BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(radiusOfCard),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Gap(gapFavoriteCardSeparator),
                                isFolder
                                    ? const Icon(
                                        FontAwesomeIcons.solidFolder,
                                        size: iconSizeItemCard,
                                        color: brown,
                                      )
                                    : fileTypeIcon(
                                        mark: fileExtension,
                                        size: iconSizeItemCard,
                                      ),
                                const Gap(gapFavoriteCardSeparator),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: sizedBoxWidth,
                                      child: Text(
                                        data[index].eventTitle,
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
                                            text: modifiedText,
                                            children: [
                                              TextSpan(
                                                text: dateModified,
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
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackbar(context, errorMessage));
          return const Center(child: Text(""));
        },
      ),
    );
  }

  void _showErrorMessageSnackbar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? "")),
    );
  }
}
