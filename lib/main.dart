import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/authentication_screens/signin_screen.dart';
import 'package:cantemus_mobile/misc/themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.light(
          background: brown,
          primary: brown,
          onPrimary: white,
          onSurface: brown,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const SignInScreen(),
    );
  }
}
