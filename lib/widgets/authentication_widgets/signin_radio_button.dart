import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class RadioButtonWidget extends StatefulWidget {
  RadioButtonWidget({
    this.isChecked = false,
    required this.text,
    super.key,
  });

  bool isChecked;
  final String text;

  @override
  State<RadioButtonWidget> createState() => _RadioButtonWidgetState();
}

class _RadioButtonWidgetState extends State<RadioButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return ListTileTheme(
      horizontalTitleGap: horizontalTitleGapValue,
      child: CheckboxListTile(
        title: Text(
          widget.text,
          style: const TextStyle(
            fontSize: rememberMeFont,
            color: brown,
          ),
        ),
        checkColor: white,
        side: const BorderSide(color: brown),
        value: widget.isChecked,
        controlAffinity: ListTileControlAffinity.leading,
        onChanged: (bool? value) {
          setState(() => widget.isChecked = value!);
        },
        activeColor: brown,
      ),
    );
  }
}
