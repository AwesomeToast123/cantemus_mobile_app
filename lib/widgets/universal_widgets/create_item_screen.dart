import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_outcome_create_item_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CreateItemScreen extends StatefulWidget {
  const CreateItemScreen({
    super.key,
  });

  @override
  State<CreateItemScreen> createState() => _CreateItemScreenState();
}

class _CreateItemScreenState extends State<CreateItemScreen> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _tags = TextEditingController();
  final TextEditingController _type = TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _lyrics = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _composer = TextEditingController();
  final TextEditingController _arranger = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _quantityOfBookletsToPrint =
      TextEditingController();

  final List<String> _labelsList = [];
  final List<String> _lyricsList = [];
  final List<String> _composerList = [];
  final List<String> _arrangerList = [];
  final List<String> _tagList = [];

  @override
  Widget build(BuildContext context) {
    return Material(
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
                inputText: _title,
                headerText: titleHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _type,
                headerText: typeTextHeader,
                isNumerical: true,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                isNumerical: true,
                inputText: _quantityOfBookletsToPrint,
                headerText: quantityOfBookletsToPrintHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _color,
                isNumerical: true,
                headerText: colorHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _name,
                headerText: nameTextHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _label,
                header: labelItemHeader,
                inputValues: _labelsList,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _tags,
                header: tagsItemHeader,
                inputValues: _tagList,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _lyrics,
                header: lyricsTextHeader,
                inputValues: _lyricsList,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _arranger,
                header: arrangerTextHeader,
                inputValues: _arrangerList,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _composer,
                header: composerTextHeader,
                inputValues: _composerList,
              ),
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
                  UniversalButton(
                    text: saveText,
                    function: () async {
                      final bool isPosted =
                          await ApiService().itemCreateApi.itemCreate(
                                type: int.parse(_type.text),
                                name: _name.text,
                                color: int.parse(_color.text),
                                bookletsQty:
                                    int.parse(_quantityOfBookletsToPrint.text),
                                title: _title.text,
                                lyrics: _lyricsList,
                                description: _description.text,
                                tag: _tagList,
                                label: _labelsList,
                                composer: _composerList,
                                arranger: _arrangerList,
                              );
                      if (isPosted == true) {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return const DialogOutcomeCreateItemWidget(
                                  outcome: true);
                            });
                      } else {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return const DialogOutcomeCreateItemWidget(
                                  outcome: false);
                            });
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
