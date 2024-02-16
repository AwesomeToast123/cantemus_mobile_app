import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

List<String> recentOwner = <String>['Me'];

class OwnerButton extends StatefulWidget {
  const OwnerButton({super.key});

  @override
  State<OwnerButton> createState() => _OwnerButtonState();
}

class _OwnerButtonState extends State<OwnerButton> {
  String dropdownValue = recentOwner.first;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: Container(
        width: filterButtonWidth,
        height: filterButtonHeight,
        padding: const EdgeInsets.all(paddingFilterButton),
        decoration: const BoxDecoration(
          color: brown,
          borderRadius: BorderRadius.all(Radius.circular(radiusFilterButton)),
        ),
        child: DropdownButton<String>(
          iconEnabledColor: white,
          hint: const Text(
            ownerItemHeader,
            style: TextStyle(
              color: white,
              fontSize: fontSizeFilterButtonItem,
            ),
          ),
          dropdownColor: white,
          onChanged: (String? newValue) {
            setState(() => dropdownValue = newValue!);
          },
          items: recentOwner.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  color: brown,
                  fontSize: fontSizeFilterButton,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
