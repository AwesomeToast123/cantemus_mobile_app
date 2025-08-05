import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

extension ExtensionEvents on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  String cutDate(String text, {String? additionalText}) {
    return text.substring(0, 10) ?? placeHolderDate;
  }

  showCustomSnackBar(BuildContext context, String notificationText) {
    final snackBar = SnackBar(
      content: Text(
        notificationText,
        style: const TextStyle(color: white),
      ),
      action: SnackBarAction(
        label: undoText,
        onPressed: () {},
      ),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
