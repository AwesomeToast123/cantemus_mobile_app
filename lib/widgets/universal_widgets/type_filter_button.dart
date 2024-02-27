import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

List<String> fileTypes = <String>['.pdf', '.mp3', '.mscv', '.mp4'];

class TypeFilterButton extends StatefulWidget {
  const TypeFilterButton({super.key});

  @override
  State<TypeFilterButton> createState() => _TypeFilterButtonState();
}

class _TypeFilterButtonState extends State<TypeFilterButton> {
  String dropdownValue = fileTypes.first;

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
            filterByText,
            style: TextStyle(
              color: white,
              fontSize: fontSizeFilterButtonItem,
            ),
          ),
          dropdownColor: white,
          onChanged: (String? newValue) {
            setState(() => dropdownValue = newValue!);
          },
          items: fileTypes.map<DropdownMenuItem<String>>((String value) {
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
