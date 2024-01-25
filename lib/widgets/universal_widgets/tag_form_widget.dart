import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:material_tag_editor/tag_editor.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/universal_widgets/tag_chip_widget.dart';

class TagFormWidget extends StatefulWidget {
  const TagFormWidget({
    required this.textInput,
    required this.header,
    super.key,
  });

  final TextEditingController textInput;
  final String header;

  @override
  State<TagFormWidget> createState() => _TagFormWidgetState();
}

class _TagFormWidgetState extends State<TagFormWidget> {
  List<String> _values = [];

  _onDelete(index) {
    setState(() {
      _values.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: white,
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.header,
              style: const TextStyle(
                fontSize: 12,
                color: charcoal,
              ),
            ),
            const Gap(5),
            Container(
              decoration: BoxDecoration(
                color: white, // Customize tag color
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: TagEditor(
                hasAddButton: true,
                controller: widget.textInput,
                length: _values.length,
                inputDecoration: const InputDecoration(
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  fillColor: white,
                ),
                tagBuilder: (contex, index) => ChipWidget(
                  index: index,
                  onDeleted: _onDelete,
                  label: _values[index],
                ),
                onTagChanged: (String newValue) {
                  setState(() => _values.add(newValue));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
