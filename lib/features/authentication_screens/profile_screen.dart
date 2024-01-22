import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: const Icon(FontAwesomeIcons.arrowLeft, color: grey),
        title: const Text(profileText),
        actions: const [
          Icon(FontAwesomeIcons.magnifyingGlass, color: brown),
          Icon(FontAwesomeIcons.rocketchat, color: brown),
          CircleAvatar(backgroundColor: brown),
        ],
      ),
      backgroundColor: gold,
      body: Container(),
    );
  }
}
