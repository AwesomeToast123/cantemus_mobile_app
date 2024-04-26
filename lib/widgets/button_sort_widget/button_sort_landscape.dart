import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/button_sort_widget/button_sort_landscape_collection.dart';
import 'package:flutter/material.dart';

class ButtonSortLandscapeWidget extends StatefulWidget {
  const ButtonSortLandscapeWidget({super.key});

  @override
  State<ButtonSortLandscapeWidget> createState() =>
      _ButtonSortLandscapeWidgetState();
}

class _ButtonSortLandscapeWidgetState extends State<ButtonSortLandscapeWidget> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(backgroundColor: MaterialStateProperty.all(brown)),
      onPressed: () {
        showDialog<void>(
          context: context,
          builder: (BuildContext context) {
            return const AlertDialog(
              title: Text(
                sortByText,
                style: TextStyle(
                  color: brown,
                  fontSize: fontSizeHeaderLandscape,
                ),
              ),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    SizedBox(
                      height: buttonSortCollectionHeight,
                      child: ButtonSortLandscapeCollection(),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: const Center(
        child: Text(
          sortByText,
          style: TextStyle(
            color: white,
            fontSize: fontSizeSortButtonText,
          ),
        ),
      ),
    );
  }
}
