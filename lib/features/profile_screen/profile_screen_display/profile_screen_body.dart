import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_display/profile_screen_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({super.key});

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
      body: const ProfileScreenContent(),
    );
  }
}
