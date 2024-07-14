import 'package:cantemus_mobile/api/api_service.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final TextEditingController _voiceRange = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _comments = TextEditingController();
  SharedPreferences? sharedPreferences;

  @override
  void dispose() {
    _comments.dispose();
    _address.dispose();
    _voiceRange.dispose();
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
              inputText: _voiceRange,
              headerText: voiceRange,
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
              inputText: _comments,
              headerText: commentText,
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
                UniversalButton(
                  text: saveText,
                  function: () async {
                    await ApiService().usersApi.profileUpdate(
                          firstName: _firstName.text,
                          lastName: _lastName.text,
                          phone: _phoneNumber.text,
                          voicePart: _voiceRange.text,
                          birthDate: 'Feb 19 2021',
                          comments: _comments.text,
                          address: _address.text,
                        );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
