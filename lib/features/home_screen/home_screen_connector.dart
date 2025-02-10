import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_content.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class HomeScreenConnector extends StatelessWidget {
  const HomeScreenConnector({
    required this.isGuest,
    super.key,
  });

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, HomeScreenVm>(
      vm: () => HomeScreenVmFactory(),
      onInit: (store) => store.dispatchAndWait(GetEventAction(actionKey: '')),
      builder: (context, vm) => HomeScreenContent(
        isGuest: isGuest,
        eventResult: vm.extractEvents,
        key: key,
      ),
    );
  }
}
