import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderForgotPassword({
  required BuildContext context,
}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          successText,
          style: TextStyle(
            color: boldGray,
          ),
        ),
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.all(paddingCreateEvents),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(radiusCircularCreateEvents),
            ),
          ),
          height: heightDialogCreateEvents,
          child: const Text(
            successPasswordChangeText,
            style: TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
              fontSize: fontSizeDialogForgot,
            ),
          ),
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  confirmText,
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
