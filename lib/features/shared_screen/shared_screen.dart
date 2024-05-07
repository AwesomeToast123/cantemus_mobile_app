import 'package:cantemus_mobile/features/shared_screen/shared_screen_landscape.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen_portrait.dart';
import 'package:flutter/material.dart';

class SharedScreen extends StatefulWidget {
  const SharedScreen({super.key});

  @override
  State<SharedScreen> createState() => _SharedScreenState();
}

class _SharedScreenState extends State<SharedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OrientationBuilder(builder: (context, orientation) {
        return orientation == Orientation.portrait
            ? const SharedScreenPortrait()
            : const SharedScreenLandscape();
      }),
    );
  }
}
