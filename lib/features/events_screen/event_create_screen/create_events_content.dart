import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/universal_button_widget.dart';


class CreateEventContent extends StatefulWidget {
  const CreateEventContent({super.key});

  @override
  State<CreateEventContent> createState() => _CreateEventContentState();
}

class _CreateEventContentState extends State<CreateEventContent> {

  final TextEditingController _name = TextEditingController();
  final TextEditingController _tags = TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _quantityOfBookletsToPrint = TextEditingController();
  final TextEditingController _addGuest = TextEditingController();
  final TextEditingController _comments = TextEditingController();


  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    _tags.dispose();
    _label.dispose();
    _color.dispose();
    _description.dispose();
    _comments.dispose();
    _quantityOfBookletsToPrint.dispose();
    _addGuest.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Material(
      color: gold,
      child: SingleChildScrollView(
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
              TagFormWidget(textInput: _tags, header: tagsItemHeader),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(textInput: _label, header: labelItemHeader),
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
      ),
    );
  }
}
