import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/authentication_success_screen.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/text_field_auth_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ConfirmProfileScreen extends StatefulWidget {
  const ConfirmProfileScreen({
    required this.signUpEmail,
    required this.signUpPassword,
    super.key,
  });

  final String signUpEmail;
  final String signUpPassword;

  @override
  State<ConfirmProfileScreen> createState() => _ConfirmProfileScreenState();
}

class _ConfirmProfileScreenState extends State<ConfirmProfileScreen> {
  final TextEditingController _confirmProfileCode = TextEditingController();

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
                controller: _confirmProfileCode,
                isPassword: false,
                icons: FontAwesomeIcons.envelopesBulk,
              ),
              const Gap(gapForgotPasswordFormAndButton),
              AuthenticationButton(
                buttonText: signUpTextHeader,
                isColored: true,
                isTextColored: false,
                callBackFunction: () async {
                  if (_confirmProfileCode.text == blankText) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          messageEmptyConfirmProfileScreen,
                          style: TextStyle(color: white),
                        ),
                        backgroundColor: brown,
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AuthenticationSuccessWidget(
                          action: () async {
                            ApiService().authenticationApi.signUp(
                                  email: widget.signUpEmail,
                                  password: widget.signUpPassword,
                                );
                          },
                          email: widget.signUpEmail,
                          password: widget.signUpPassword,
                          isSuccess: true,
                        ),
                      ),
                    );

                    await ApiService().authenticationApi.confirmProfile(
                          confirmationCode: _confirmProfileCode.text,
                          email: widget.signUpEmail,
                        );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
