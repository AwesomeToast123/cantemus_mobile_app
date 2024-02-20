import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/creation_screens/create_piece_screen/create_piece.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:file_picker/file_picker.dart';

//1st - implement the file picker
//2nd - implement the pdf viewer

class FavoritesScreenWindow extends StatefulWidget {
  const FavoritesScreenWindow({super.key});

  @override
  State<FavoritesScreenWindow> createState() => _FavoritesScreenWindowState();
}

class _FavoritesScreenWindowState extends State<FavoritesScreenWindow> {
  List<bool> isSelect = [true, false];

  final screensFab = [
    const CreatePiece(),
    const CreateFolderScreen(),
  ];

  FilePickerResult? result;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 1,
        mainAxisSpacing: 5,
        crossAxisCount: 2,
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Center(
                    child: Image.asset(
                      'images/Pyg.jpg',
                      width: imageWidthWindow,
                      height: imageHeightWindow,
                    ),
                  ),
                  const Gap(20),
                  const FittedBox(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(backgroundColor: brown),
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
                            SizedBox(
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
                              onPressed: null,
                              icon: Icon(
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
