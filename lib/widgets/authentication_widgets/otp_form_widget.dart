import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/otp_textfield.dart';

class OtpForm extends StatefulWidget {
  const OtpForm({super.key});

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  int _secondsRemaining = secondsRemainingValue;
  bool hasRestart = false;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            OtpTextFieldWidget(),
            OtpTextFieldWidget(),
            OtpTextFieldWidget(),
            OtpTextFieldWidget(),
          ],
        ),
        GestureDetector(
          onTap: !hasRestart ? () => _restartTimer() : null,
          child: Text(
            _secondsRemaining == zeroSeconds
                ? resendNow
                : 'Resend in $_secondsRemaining',
            style: const TextStyle(color: brown, fontSize: resendFontSize),
          ),
        ),
      ],
    );
  }

  void _startTimer() {
    _secondsRemaining = secondsRemainingValue;
    const oneSec = Duration(seconds: oneSecond);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_secondsRemaining == zeroSeconds) {
          hasRestart = !hasRestart;
          _cancelTimer();
        } else {
          setState(() {
            _secondsRemaining--;
          });
        }
      },
    );
  }

  void _cancelTimer() {
    if (_timer != null && _timer.isActive) {
      _timer.cancel();
    }
  }

  void _restartTimer() {
    _timer.cancel();
    _startTimer();
  }
}
