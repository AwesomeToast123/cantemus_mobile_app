import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class DialogDropdown extends StatefulWidget {
  const DialogDropdown({super.key});

  @override
  State<DialogDropdown> createState() => _DialogDropdownState();
}

class _DialogDropdownState extends State<DialogDropdown> {
  String dropdownValue = publicString;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: dropDownWidth,
      height: dropDownHeight,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: dropdownValue,
          icon:
              const FaIcon(FontAwesomeIcons.solidSquareCaretDown, color: brown),
          iconSize: dropDownIconSize,
          elevation: dropDownElevation,
          style: const TextStyle(fontSize: fontSizeDropDown),
          onChanged: (String? newValue) {
            setState(() {
              dropdownValue = newValue!;
            });
          },
          items: <String>[publicString, privateString]
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(color: boldGray),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
