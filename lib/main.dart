import 'package:flutter/material.dart';
import 'package:opalit_mobile/features/signin_screen.dart';
import 'package:opalit_mobile/misc/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: SignInScreen(),
    );
  }
}
