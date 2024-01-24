import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_form.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_general_access.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_show_people_access.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_textarea.dart';
import 'package:opalit_mobile/misc/themes.dart';

class ScreenBodyDialogWidget extends StatelessWidget {
  const ScreenBodyDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const  SingleChildScrollView(
      child: Column(
        children: [
          DialogForm(),
          Gap(gapDialogSeparator),
          SizedBox(
            width: widgetWidth,
            height: showPeopleAccessHeight,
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
                DialogShowPeopleAccess(),
              ],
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
            height: textAreaHeight,
            child: DialogTextArea(),
          ),
        ],
      ),
    );
  }
}
