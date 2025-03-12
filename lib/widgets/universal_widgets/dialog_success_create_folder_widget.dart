import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class DialogSuccessCreateFolderWidget extends StatelessWidget {
  const DialogSuccessCreateFolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: AlertDialog(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          successText,
          style: TextStyle(
            color: brown,
            fontWeight: FontWeight.w500,
            height: textHeightDialog,
          ),
        ),
        content: Container(
          padding: const EdgeInsets.all(paddingCreateEvents),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(radiusCircularCreateEvents),
            ),
          ),
          height: heightDialogCreateEvents,
          child: const Text(
            folderUploadSuccessText,
            style: TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: <Widget>[
          GestureDetector(
            onTap: () {},
            child: const Text(
              okConfirmationText,
              style: TextStyle(
                color: brown,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
