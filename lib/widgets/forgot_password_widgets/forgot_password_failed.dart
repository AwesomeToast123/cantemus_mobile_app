import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderForgotPasswordFailed({
  required BuildContext context,
}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text(
          errorText,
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
            failedPasswordChangeText,
            style: TextStyle(
              color: boldGray,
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
