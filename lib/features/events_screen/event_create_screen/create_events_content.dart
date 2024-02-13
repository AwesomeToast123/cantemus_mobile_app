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
              TagFormWidget(textInput: _addGuest, header: addGuestHeaderText),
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
                      function: () =>
                          _dialogBuilder(context, dialogCreateEventText)),
                  const Gap(gapFooterProfile),
                  UniversalButton(text: saveAndSendText, function: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _dialogBuilder(BuildContext context, String title) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: white,
          surfaceTintColor: Colors.transparent,
          content: Container(
            padding: const EdgeInsets.all(paddingCreateEvents),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(
                    Radius.circular(radiusCircularCreateEvents))),
            height: heightDialogCreateEvents,
            child: Text(
              title,
              style: const TextStyle(
                color: boldGray,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    backToEditingText,
                    style: TextStyle(
                      color: boldGray,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    sendText,
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
