import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/text_field_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreenUpdate extends StatefulWidget {
  const ProfileScreenUpdate({super.key});

  @override
  State<ProfileScreenUpdate> createState() => _ProfileScreenUpdateState();
}

class _ProfileScreenUpdateState extends State<ProfileScreenUpdate>
{
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();
  final TextEditingController _voiceRange = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _comments = TextEditingController();
  final TextEditingController _birthDate = TextEditingController();
  final List<String> _valuesEmail = [];
  final List<String> _valuesPhone = [];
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
    return Scaffold(
      backgroundColor: gold,
      body:   SingleChildScrollView(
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
              TagFormWidget(
                textInput: _email,
                header: emailText,
                inputValues: _valuesEmail,
              ),
              const Gap(gapTextFieldSeparator),
              TagFormWidget(
                textInput: _phoneNumber,
                header: phoneNumberText,
                isNumerical: true,
                inputValues: _valuesPhone,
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
                inputText: _birthDate,
                headerText: dateHeaderText,
                isDatePicker: true,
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
                        birthDate: _birthDate.text,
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
      ),
    );
  }
}
