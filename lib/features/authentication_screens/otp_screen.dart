import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/features/authentication_screens/sign_in_feature/signin_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/otp_form_widget.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    this.eventDetail,
    super.key,
  });

  final Async<List<EventModel>>? eventDetail;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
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
              const Gap(gapBetweenHeader),
              const Center(
                child: Text(
                  enterOtp,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: signInTextFont,
                    color: charcoal,
                  ),
                ),
              ),
              const Gap(gapOtpAndHeader),
              const OtpForm(),
              const Gap(gapForgotPasswordFormAndButton),
              AuthenticationButton(
                buttonText: confirmText,
                callBackFunction: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SignInScreen(eventDetail: widget.eventDetail),
                  ),
                ),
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
