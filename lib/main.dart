import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/sign_in_connector.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final store = Store<AppState>(
    initialState: AppState(),
    actionObservers: kReleaseMode ? null : [ConsoleActionObserver<AppState>()],
  );
  runApp(
    StoreProvider(
      store: store,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.light(
          surface: brown,
          primary: brown,
          onPrimary: white,
          onSurface: brown,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const SignInConnector(),
    );
  }
}
