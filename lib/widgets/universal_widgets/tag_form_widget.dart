import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:material_tag_editor/tag_editor.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_chip_widget.dart';

class TagFormWidget extends StatefulWidget {
  const TagFormWidget({
    required this.textInput,
    required this.header,
    required this.inputValues,
    this.isNumerical = false,
    this.textFontWeight,
    this.textColor,
    super.key,
  });

  final TextEditingController textInput;
  final String header;
  final bool isNumerical;
  final List<String> inputValues;
  final Color? textColor;
  final FontWeight? textFontWeight;

  @override
  State<TagFormWidget> createState() => _TagFormWidgetState();
}

class _TagFormWidgetState extends State<TagFormWidget> {
  //final List<String> _values = [];

  _onDelete(index) {
    setState(() {
      widget.inputValues.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: white),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.header,
              style: TextStyle(
                fontSize: fontSizeTag,
                color: widget.textColor ?? charcoal,
                fontWeight: widget.textFontWeight,
              ),
            ),
            const Gap(gapTagFormWidget),
            Container(
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(formCircularBorder),
              ),
              child: TagEditor(
                hasAddButton: true,
                controller: widget.textInput,
                length: widget.inputValues.length,
                keyboardType: widget.isNumerical
                    ? TextInputType.number
                    : TextInputType.multiline,
                inputDecoration: const InputDecoration(
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  iconColor: brown,
                ),
                tagBuilder: (context, index) => ChipWidget(
                  index: index,
                  onDeleted: _onDelete,
                  label: widget.inputValues[index],
                ),
                onTagChanged: (String newValue) {
                  setState(() {
                    widget.inputValues.add(newValue);
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
