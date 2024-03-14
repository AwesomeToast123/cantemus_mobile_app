import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderCreateEvent(BuildContext context, String title) {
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
                  Radius.circular(radiusCircularCreateEvents))),
          height: heightDialogCreateEvents,
          child: Text(
            title,
            style: const TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  backToEditingText,
                  style: TextStyle(
                    color: boldGray,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  sendText,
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
