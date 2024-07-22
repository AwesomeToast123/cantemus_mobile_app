import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderCreatedEvent({required BuildContext context}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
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
            eventCreatedNotification,
            style: TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    },
  );
}
