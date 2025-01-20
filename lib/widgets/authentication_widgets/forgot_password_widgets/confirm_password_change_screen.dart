import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/text_field_auth_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ConfirmPasswordChangeScreen extends StatefulWidget {
  const ConfirmPasswordChangeScreen({
    required this.signUpEmail,
    required this.callBackFunction,
    super.key,
  });

  final String signUpEmail;
  final VoidCallback callBackFunction;

  @override
  State<ConfirmPasswordChangeScreen> createState() =>
      _ConfirmPasswordChangeScreenState();
}

class _ConfirmPasswordChangeScreenState
    extends State<ConfirmPasswordChangeScreen> {
  final TextEditingController _confirmChangePasswordCode =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: gold,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(signInScreenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(gapTopOfTitle),
              const Center(
                child: Text(
                  titleText,
                  style: TextStyle(
                    fontFamily: 'Nautigal Bold',
                    fontSize: titleFont,
                  ),
                ),
              ),
              const Gap(gapForgotPasswordHeader),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    almostThereText,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: signInTextFont,
                      color: charcoal,
                    ),
                  ),
                  Text(
                    confirmProfileInstruction,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: createAnAccountFont,
                      color: charcoal,
                    ),
                  ),
                ],
              ),
              const Gap(gapForgotPasswordHeader),
              AuthenticationTextFieldWidget(
                hintText: confirmationCodeText,
                controller: _confirmChangePasswordCode,
                isPassword: false,
                icons: FontAwesomeIcons.envelopesBulk,
              ),
              const Gap(gapForgotPasswordFormAndButton),
              AuthenticationButton(
                buttonText: signUpTextHeader,
                isColored: true,
                isTextColored: false,
                callBackFunction: () async {
                  await ApiService().authenticationApi.confirmChangePassword(
                        confirmationCode: _confirmChangePasswordCode.text,
                        email: widget.signUpEmail,
                      );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
