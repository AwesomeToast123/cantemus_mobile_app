import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';

class CreatePieceContent extends StatefulWidget {
  const CreatePieceContent({super.key});

  @override
  State<CreatePieceContent> createState() => _CreatePieceContentState();
}

class _CreatePieceContentState extends State<CreatePieceContent> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _lyricists = TextEditingController();
  final TextEditingController _composer = TextEditingController();
  final TextEditingController _arranger = TextEditingController();
  final TextEditingController _quantityOfBookletsToPrint =
      TextEditingController();
  final TextEditingController _label = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _description = TextEditingController();

  final List<String> _valuesLyricists = [];
  final List<String> _valuesLabel = [];
  final List<String> _valuesComposer = [];
  final List<String> _valuesArranger = [];

  @override
  void dispose() {
    _color.dispose();
    _description.dispose();
    _label.dispose();
    _arranger.dispose();
    _lyricists.dispose();
    _composer.dispose();
    _quantityOfBookletsToPrint.dispose();
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(paddingProfileScreen),
        child: Column(
          children: [
            const ImagePickWidget(text: addPiecetip),
            const Gap(gapTextFieldSeparatorImage),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _title,
              headerText: titleHeader,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _lyricists,
              header: lyricistsHeader,
              inputValues: _valuesLyricists,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _composer,
              inputValues: _valuesComposer,
              header: composerHeader,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _arranger,
              header: arrangerHeader,
              inputValues: _valuesArranger,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _quantityOfBookletsToPrint,
              headerText: quantityOfBookletsToPrintHeader,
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
