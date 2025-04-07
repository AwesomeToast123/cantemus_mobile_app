import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/share_dialog_widget.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_footer.dart';
import 'package:flutter/material.dart';

class DialogShareWidget extends StatelessWidget {
  const DialogShareWidget({
    required this.eventUuid,
    required this.title,
    super.key,
  });

  final String title;
  final String eventUuid;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: AlertDialog(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          '$shareDialogString' '$title',
          maxLines: maxLinesShareDialog,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: brown,
            fontWeight: FontWeight.w500,
            height: textHeightDialog,
          ),
        ),
        content: const ScreenBodyDialogWidget(),
        actions: const <Widget>[
          DialogFooter(
            eventId: blankText,
            users: blankText,
          ),
        ],
      ),
    );
  }
}
