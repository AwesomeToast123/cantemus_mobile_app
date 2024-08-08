import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/forgot_password_widgets/confirm_forgot_passsword_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/text_field_auth_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    this.eventDetail,
    super.key,
  });

  final Async<List<EventModel>>? eventDetail;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  SharedPreferences? sharedPreferences;
  final TextEditingController _forgotPassword = TextEditingController();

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
                    forgotPasswordHeader,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: signInTextFont,
                      color: charcoal,
                    ),
                  ),
                  Text(
                    noWorriesText,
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
                hintText: emailText,
                controller: _forgotPassword,
                isPassword: false,
                icons: FontAwesomeIcons.envelopesBulk,
              ),
              const Gap(gapForgotPasswordFormAndButton),
              AuthenticationButton(
                buttonText: nextText,
                callBackFunction: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ConfirmForgotPasswordScreen(
                        email: '',
                      ),
                    ),
                  );
                  /*
                  sharedPreferences = await SharedPreferences.getInstance();
                  var email = sharedPreferences?.getString('email');

                  final bool isChanged =
                      await ApiService().authenticationApi.changePassword(
                            email: email.toString(),
                            password: _forgotPassword.text,
                          );
                  if (isChanged == true) {
                    dialogBuilderForgotPassword(context: context);
                  } else {
                    dialogBuilderForgotPasswordFailed(context: context);
                  }
                   */
                },
                isColored: true,
                isTextColored: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
