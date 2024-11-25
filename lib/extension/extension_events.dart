import 'package:cantemus_mobile/misc/constants.dart';
import 'package:flutter/material.dart';

extension ExtensionEvents on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  String cutDate(String text, {String? additionalText}) {
    return text.substring(0, 10) ?? placeHolderDate;
  }
}
