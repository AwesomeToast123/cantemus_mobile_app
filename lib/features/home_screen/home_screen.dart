import 'package:flutter/material.dart';
import 'package:opalit_mobile/features/home_screen/home_screen_content.dart';
import 'package:opalit_mobile/widgets/screen_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScreenBody(
      body: HomeScreenContent(),
    );
  }
}
