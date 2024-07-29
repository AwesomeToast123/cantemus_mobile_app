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

  @override
  void dispose() {
    _title.dispose();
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
              TagFormWidget(textInput: _label, header: labelItemHeader),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(textInput: _tags, header: tagsItemHeader),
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
                      qty: 2,
                      color: 2,
                      image: "",
                      date: _date.text,
                      labels: [],
                      tags: [],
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
