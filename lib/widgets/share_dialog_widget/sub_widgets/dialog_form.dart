import 'package:cantemus_mobile/widgets/universal_widgets/tag_chip_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:material_tag_editor/tag_editor.dart';

class DialogForm extends StatefulWidget {
  const DialogForm({
    required this.inputValues,
    super.key,
  });

  final List<String> inputValues;

  @override
  State<DialogForm> createState() => _DialogFormState();
}

class _DialogFormState extends State<DialogForm> {
  bool empty = true;
  late TextEditingController _addPeopleGroupText;
  final List<String> _valuesGuest = [];

  _onDelete(index) {
    setState(() {
      _valuesGuest.removeAt(index);
    });
  }

  @override
  void initState() {
    super.initState();
    _addPeopleGroupText = TextEditingController(text: emptyLabel);
  }
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: Container(
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(formCircularBorder),
        ),
        height: searchBarHeight,
        child: TagEditor(
          hasAddButton: true,
          controller: _addPeopleGroupText,
          length: _valuesGuest.length,
          keyboardType: TextInputType.multiline,
          inputDecoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
              borderSide: const BorderSide(color: brown, width: borderWidth),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(width: enabledBorderSideWidth, color: brown),
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
            ),
            enabledBorder:  OutlineInputBorder(
              borderSide:
              const BorderSide(width: enabledBorderSideWidth, color: brown),
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
            ),
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            iconColor: brown,
          ),
          tagBuilder: (context, index) => ChipWidget(
            index: index,
            onDeleted: _onDelete,
            label: _valuesGuest[index],
          ),
          onTagChanged: (String newValue) {
            setState(() {
              _valuesGuest.add(newValue);
            });
          },
        ),
      ),
    );
  }
}
