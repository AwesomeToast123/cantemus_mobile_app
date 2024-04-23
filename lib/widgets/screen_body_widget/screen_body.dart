import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/screen_body_widget/screen_body_landscape.dart';
import 'package:cantemus_mobile/widgets/screen_body_widget/screen_body_portrait.dart';
import 'package:flutter/material.dart';

class ScreenBody extends StatefulWidget {
  const ScreenBody({super.key});

  @override
  State<ScreenBody> createState() => _ScreenBodyState();
}

class _ScreenBodyState extends State<ScreenBody> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: OrientationBuilder(builder: (context, orientation) {
        return orientation == Orientation.portrait
            ? const ScreenBodyPortrait()
            : const ScreenBodyLandscape();
      }),
    );
  }
}
