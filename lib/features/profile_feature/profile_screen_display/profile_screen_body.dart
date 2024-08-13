import 'package:cantemus_mobile/features/profile_feature/profile_screen_display/profile_guest_screen.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_display/profile_screen_update.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({
    required this.isGuest,
    super.key,
  });

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      appBar: AppBar(
        scrolledUnderElevation: shadowElevationValue,
        iconTheme: const IconThemeData(color: grey),
        backgroundColor: gold,
        title: const Text(
          profileText,
          style: TextStyle(
            color: grey,
            fontSize: fontSizeHeader,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.rocketchat,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: CircleAvatar(backgroundColor: brown),
          ),
        ],
      ),
      body: isGuest ? const ProfileScreenContent() : const ProfileGuestScreen(),
    );
  }
}
