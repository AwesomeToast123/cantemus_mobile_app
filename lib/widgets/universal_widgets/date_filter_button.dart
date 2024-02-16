import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

List<String> recentSort = <String>['Newest', 'Oldest'];

class DateFilterButton extends StatefulWidget {
  const DateFilterButton({super.key});

  @override
  State<DateFilterButton> createState() => _DateFilterButtonState();
}

class _DateFilterButtonState extends State<DateFilterButton> {
  String dropdownValue = recentSort.first;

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
            sortByText,
            style: TextStyle(
              color: white,
              fontSize: fontSizeFilterButtonItem,
            ),
          ),
          dropdownColor: white,
          onChanged: (String? newValue) {
            setState(() => dropdownValue = newValue!);
          },
          items: recentSort.map<DropdownMenuItem<String>>((String value) {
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
