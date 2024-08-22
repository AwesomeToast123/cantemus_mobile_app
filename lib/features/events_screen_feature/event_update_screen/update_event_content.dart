import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/event_widgets/dialog_updated_notification_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class UpdateEventContent extends StatefulWidget {
  const UpdateEventContent({
    required this.eventId,
    super.key,
  });

  final String eventId;

  @override
  State<UpdateEventContent> createState() => _UpdateEventContentState();
}

class _UpdateEventContentState extends State<UpdateEventContent> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _comments = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _tags = TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _date = TextEditingController();
  final TextEditingController _addGuest = TextEditingController();
  final TextEditingController _qty = TextEditingController();
  final TextEditingController _image = TextEditingController();

  final List<String> _valuesLabel = [];
  final List<String> _valuesTags = [];

  @override
  void dispose() {
    _title.dispose();
    _image.dispose();
    _qty.dispose();
    _location.dispose();
    _tags.dispose();
    _label.dispose();
    _color.dispose();
    _comments.dispose();
    _addGuest.dispose();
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
                inputText: _qty,
                headerText: commentText,
              ),
              const Gap(gapTextFieldSeparator),
              TextFieldProfileWidget(
                isAddable: true,
                inputText: _image,
                headerText: commentText,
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
                inputText: _color,
                headerText: colorHeader,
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
              const Gap(gapTextFieldSeparator),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  UniversalButton(
                    text: saveText,
                    function: () async => dialogBuilderUpdatedEvent(
                      context: context,
                      eventId: widget.eventId,
                      title: _title.text,
                      comment: _comments.text,
                      location: _location.text,
                      qty: int.parse(_qty.text),
                      color: int.parse(_color.text),
                      image: _image.text,
                      date: _date.text,
                      labels: _valuesLabel,
                      tags: _valuesTags,
                    ),
                  ),
                  const Gap(gapFooterProfile),
                  UniversalButton(
                    text: saveAndSendText,
                    function: () {},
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
