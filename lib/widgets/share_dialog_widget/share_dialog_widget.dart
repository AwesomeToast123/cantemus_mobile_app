import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_form.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_general_access.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_show_people_access.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_textarea.dart';

class ScreenBodyDialogWidget extends StatelessWidget {
  const ScreenBodyDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      reverse: true,
      child: Column(
        children: [
          DialogForm(inputValues: []),
          Gap(gapDialogSeparator),
          FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: widgetWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    peopleWithAccessText,
                    style: TextStyle(
                      color: charcoal,
                      fontSize: fontSizePeopleWithAccess,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(gapPeopleWithAccess),
                  DialogShowPeopleAccess(),
                ],
              ),
            ),
          ),
          Divider(),
          SizedBox(
            width: widgetWidth,
            height: generalAccessHeight,
            child: DialogGeneralAccess(),
          ),
          SizedBox(
            width: widgetWidth,
            child: DialogTextArea(),
          ),
        ],
      ),
    );
  }
}
