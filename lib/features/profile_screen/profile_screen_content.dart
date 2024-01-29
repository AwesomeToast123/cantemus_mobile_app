import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:opalit_mobile/widgets/universal_widgets/universal_button_widget.dart';

class ProfileScreenContent extends StatefulWidget {
  const ProfileScreenContent({super.key});

  @override
  State<ProfileScreenContent> createState() => _ProfileScreenContentState();
}

class _ProfileScreenContentState extends State<ProfileScreenContent> {
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();
  final TextEditingController _voiceOfPart = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _presentation = TextEditingController();

  @override
  void dispose() {
    _presentation.dispose();
    _address.dispose();
    _voiceOfPart.dispose();
    _phoneNumber.dispose();
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: Container(
        padding: const EdgeInsets.all(paddingProfileScreen),
        child: Column(
          children: [
            const ImagePickWidget(text: addProfileTip),
            const Gap(gapTextFieldSeparatorImage),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _firstName,
              headerText: firstNameText,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _lastName,
              headerText: lastNameText,
            ),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(textInput: _email, header: emailText),
            const Gap(gapTextFieldSeparator),
            TagFormWidget(
              textInput: _phoneNumber,
              header: phoneNumberText,
              isNumerical: true,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _voiceOfPart,
              headerText: voiceOfPart,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _address,
              headerText: addressText,
              minLines: minLines,
              maxLines: maxLines,
              height: textAreaHeightProfile,
            ),
            const Gap(gapTextFieldSeparator),
            TextFieldProfileWidget(
              isAddable: true,
              inputText: _presentation,
              headerText: presentationText,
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
