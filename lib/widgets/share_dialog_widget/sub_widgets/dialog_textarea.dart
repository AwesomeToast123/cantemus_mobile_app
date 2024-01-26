import 'package:flutter/material.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/authentication_widgets/signin_radio_button.dart';

class DialogTextArea extends StatefulWidget {
  const DialogTextArea({super.key});

  @override
  State<DialogTextArea> createState() => _DialogTextAreaState();
}

class _DialogTextAreaState extends State<DialogTextArea> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            messageAccessText,
            style: TextStyle(color: boldGray, fontWeight: FontWeight.w500),
          ),
          const TextField(
            style: TextStyle(
              height: dialogHeightTextArea,
            ),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(width: borderSideWidth, color: boldGray),
              ),
            ),
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            minLines: minLines,
            maxLines: maxLines,
          ),
          RadioButtonWidget(text: notifyPeopleText),
        ],
      ),
    );
  }
}
