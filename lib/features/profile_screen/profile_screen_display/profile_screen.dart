import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_display/profile_screen_body.dart';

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
