import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/signin_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/authentication_success_screen.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/confirm_profile_widgets/confirm_authentication_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/text_field_auth_widget.dart';
import 'package:cantemus_mobile/api/api_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    this.eventDetail,
    super.key,
  });

  final Async<List<EventModel>>? eventDetail;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _registerEmail = TextEditingController();
  final TextEditingController _registerPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: gold,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(signInScreenPadding),
          child: SingleChildScrollView(
            reverse: true,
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
                const Gap(gapBetweenHeader),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      signUpTextHeader,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: signInTextFont,
                        color: charcoal,
                      ),
                    ),
                    Text(
                      createAnAccount,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: createAnAccountFont,
                        color: charcoal,
                      ),
                    ),
                  ],
                ),
                const Gap(gapBetweenHeaderAndForms),
                AuthenticationTextFieldWidget(
                  hintText: emailText,
                  controller: _registerEmail,
                  isPassword: false,
                  icons: FontAwesomeIcons.envelopesBulk,
                ),
                const Gap(gapBetweenForms),
                AuthenticationTextFieldWidget(
                  hintText: passwordText,
                  controller: _registerPassword,
                  isPassword: true,
                  icons: FontAwesomeIcons.lock,
                ),
                const Gap(gapBetweenFormsAndButton),
                FittedBox(
                  child: AuthenticationButton(
                    buttonText: signUpTextHeader,
                    isColored: true,
                    isTextColored: false,
                    callBackFunction: () async => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const AuthenticationSuccessWidget(
                            isSuccess: true,
                          ),
                        ),
                      ),
                      ApiService().authenticationApi.signUp(
                            email: _registerEmail.text,
                            password: _registerPassword.text,
                          ),
                    },
                  ),
                ),
                const Gap(gapBetweenButtons),
                FittedBox(
                  child: AuthenticationButton(
                    buttonText: alreadyHaveAnAccount,
                    callBackFunction: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SignInScreen(eventDetail: widget.eventDetail),
                      ),
                    ),
                    isColored: false,
                    isTextColored: true,
                    fontSize: signUpTextFont,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
