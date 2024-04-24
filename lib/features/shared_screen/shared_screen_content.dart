import 'package:cantemus_mobile/features/shared_screen/shared_screen.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen_landscape.dart';
import 'package:flutter/material.dart';

class SharedScreenContent extends StatefulWidget {
  const SharedScreenContent({super.key});

  @override
  State<SharedScreenContent> createState() => _SharedScreenContentState();
}

class _SharedScreenContentState extends State<SharedScreenContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OrientationBuilder(builder: (context, orientation) {
        return orientation == Orientation.portrait
            ? const SharedScreen()
            : const SharedScreenLandscape();
      }),
    );
  }
}
