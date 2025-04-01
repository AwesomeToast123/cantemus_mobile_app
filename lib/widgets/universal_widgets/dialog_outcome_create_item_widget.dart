import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class DialogOutcomeCreateItemWidget extends StatelessWidget {
  const DialogOutcomeCreateItemWidget({ required this.outcome,});

  final bool outcome;

  @override
  Widget build(BuildContext context) {
    return  FittedBox(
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
          child: Text(
            outcome ? itemCreateSuccessText : itemCreateFailureText,
            style: const TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: <Widget>[
          GestureDetector(
            onTap: () => Navigator.pop(context),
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
