import 'package:cantemus_mobile/widgets/event_widgets/dialog_create_event_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';

class CreateEventContent extends StatefulWidget {
  const CreateEventContent({super.key});

  @override
  State<CreateEventContent> createState() => _CreateEventContentState();
}

class _CreateEventContentState extends State<CreateEventContent> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _tags = TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _quantityOfBookletsToPrint =
      TextEditingController();
  final TextEditingController _addGuest = TextEditingController();
  final TextEditingController _comments = TextEditingController();
  final TextEditingController _time = TextEditingController();
  final TextEditingController _date = TextEditingController();
  final TextEditingController _pieces = TextEditingController();

  final List<String> _valuesGuest = [];
  final List<String> _valuesLabel = [];
  final List<String> _valuesTags = [];

  @override
  void dispose() {
    _title.dispose();
    _location.dispose();
    _tags.dispose();
    _label.dispose();
    _color.dispose();
    _description.dispose();
    _comments.dispose();
    _quantityOfBookletsToPrint.dispose();
    _addGuest.dispose();
    _time.dispose();
    _date.dispose();
    _pieces.dispose();
    super.dispose();
  }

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
                inputText: _comments,
                headerText: commentText,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _time,
                headerText: timeHeaderText,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _location,
                headerText: locationHeaderText,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _quantityOfBookletsToPrint,
                headerText: quantityOfBookletsToPrintHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _color,
                headerText: colorHeader,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _addGuest,
                header: addGuestHeaderText,
                inputValues: _valuesGuest,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _date,
                headerText: dateHeaderText,
                isDatePicker: true,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _label,
                header: labelItemHeader,
                inputValues: _valuesLabel,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _tags,
                header: tagsItemHeader,
                inputValues: _valuesTags,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _pieces,
                headerText: addPiecesHeaderText,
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
                  UniversalButton(
                    text: saveText,
                    function: () => dialogBuilderCreateEvent(
                      context: context,
                      title: dialogCreateEventText,
                      eventTitle: _title.text,
                      label: _valuesLabel,
                      date: _date.text,
                      comment: _comments.text,
                      location: _location.text,
                      qty: int.parse(_quantityOfBookletsToPrint.text),
                      color: int.parse(_color.text),
                      tags: _valuesTags,
                    ),
                  ),
                  const Gap(gapFooterProfile),
                  UniversalButton(
                    text: saveAndSendText,
                    function: () => dialogBuilderCreateEvent(
                      context: context,
                      title: dialogCreateEventText,
                      eventTitle: _title.text,
                      label: _valuesLabel,
                      date: _date.text,
                      comment: _comments.text,
                      location: _location.text,
                      qty: int.parse(_quantityOfBookletsToPrint.text),
                      color: int.parse(_color.text),
                      tags: _valuesTags,
                    ),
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
