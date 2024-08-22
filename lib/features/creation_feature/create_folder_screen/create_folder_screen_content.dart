import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';

class CreateFolderContent extends StatefulWidget {
  const CreateFolderContent({super.key});

  @override
  State<CreateFolderContent> createState() => _CreateFolderContentState();
}

class _CreateFolderContentState extends State<CreateFolderContent> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _tags = TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _description = TextEditingController();

  final List<String> _valuesTags = [];
  final List<String> _valuesLabel = [];

  @override
  void dispose() {
    _name.dispose();
    _tags.dispose();
    _label.dispose();
    _color.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(paddingProfileScreen),
        child: Column(
          children: [
            const ImagePickWidget(text: addFolderTip),
            const Gap(gapTextFieldSeparatorImage),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _name,
              headerText: nameItemHeader,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _tags,
              header: tagsItemHeader,
              inputValues: _valuesTags,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _label,
              header: labelItemHeader,
              inputValues: _valuesLabel,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _color,
              headerText: colorHeader,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _description,
              headerText: descriptionHeader,
              minLines: minLines,
              maxLines: maxLines,
              height: textAreaHeightProfile,
            ),
            const Gap(gapTextFieldSeparator),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(cancelText),
                const Gap(gapFooterProfile),
                UniversalButton(text: saveText, function: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
