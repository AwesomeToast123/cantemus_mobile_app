import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:opalit_mobile/misc/themes.dart';

Widget AppB() {
  return AppBar(
    leading: const Icon(FontAwesomeIcons.arrowLeft, color: grey),
    title: const Text("Profile"),
    actions: const [
      Icon(FontAwesomeIcons.magnifyingGlass, color: brown),
      Icon(FontAwesomeIcons.rocketchat, color: brown),
      CircleAvatar(backgroundColor: brown),
    ],
  );
}
