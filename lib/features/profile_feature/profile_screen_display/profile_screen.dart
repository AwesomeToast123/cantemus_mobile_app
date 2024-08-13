import 'package:cantemus_mobile/features/profile_feature/profile_screen_display/profile_screen_body.dart';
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
