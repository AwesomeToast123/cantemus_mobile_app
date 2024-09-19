import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/sign_in_connector.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:developer' as developer;
import 'package:flutter/services.dart';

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

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<ConnectivityResult> _connectionStatus = [
    ConnectivityResult.none,
    ConnectivityResult.wifi,
    ConnectivityResult.mobile
  ];

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  late bool isConnected;

  @override
  void initState() {
    super.initState();
    initConnectivity();

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  Future<void> initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      developer.log('Couldn\'t check connectivity status', error: e);
      return;
    }

    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (ConnectivityResult.mobile != false ||
        ConnectivityResult.wifi != false ||
        ConnectivityResult.none != false) {
      isConnected = true;
    } else {
      isConnected = false;
    }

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
      home: SignInConnector(
        isConnected: isConnected,
      ),
    );
  }
}
