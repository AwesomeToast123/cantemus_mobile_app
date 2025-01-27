import 'package:cantemus_mobile/api/api_service.dart';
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
  final TextEditingController _newPassword = TextEditingController();
  final TextEditingController _email = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //resizeToAvoidBottomInset: false,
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
                  controller: _email,
                  isPassword: false,
                  icons: FontAwesomeIcons.envelopesBulk,
                ),
                const Gap(gapForgotPasswordHeader),
                AuthenticationTextFieldWidget(
                  hintText: newPasswordHintText,
                  controller: _newPassword,
                  isPassword: false,
                  icons: FontAwesomeIcons.envelopesBulk,
                ),
                const Gap(gapForgotPasswordFormAndButton),
                FittedBox(
                  child: AuthenticationButton(
                    buttonText: nextText,
                    callBackFunction: () async {
                      if (_email.text.isEmpty || _newPassword.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              notificationEmpty,
                              style: TextStyle(color: white),
                            ),
                            backgroundColor: brown,
                          ),
                        );
                      } else {
                        ApiService().authenticationApi.changePassword(
                          email: _email.toString(),
                          password: _newPassword.toString(),
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConfirmForgotPasswordScreen(
                              email: _email.text,
                            ),
                          ),
                        );
                      }
                    },
                    isColored: true,
                    isTextColored: false,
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
