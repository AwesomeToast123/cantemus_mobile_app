import 'package:cantemus_mobile/widgets/profile_screen_widgets/profile_screen_body.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.isGuest,
    super.key,
  });

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    return ProfileScreenBody(isGuest: isGuest);
  }
}
