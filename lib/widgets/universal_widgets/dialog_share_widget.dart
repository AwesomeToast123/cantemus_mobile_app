import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/share_dialog_widget.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_footer.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilder(BuildContext context, String title) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          '$shareDialogString' '$title',
          style: const TextStyle(
            color: brown,
            fontWeight: FontWeight.w500,
            height: 2,
          ),
        ),
        content: const ScreenBodyDialogWidget(),
        actions: const <Widget>[
          DialogFooter(),
        ],
      );
    },
  );
}
