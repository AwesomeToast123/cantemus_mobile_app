import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/welcome_name_feature/welcome_name_vm.dart';
import 'package:cantemus_mobile/features/welcome_name_feature/welcome_name_widget.dart';
import 'package:cantemus_mobile/state/actions/profile_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class WelcomeNameConnector extends StatelessWidget {
  const WelcomeNameConnector({
    this.isGuest,
    super.key,
  });

  final bool? isGuest;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, WelcomeNameVm>(
      vm: () => WelcomeNameVmFactory(),
      onInit: (store) => store.dispatchAndWait(GetProfileAction(actionKey: '')),
      builder: (context, vm) => WelcomeNameWidget(
        profileResult: vm.extractProfile,
        isGuest: isGuest,
      ),
    );
  }
}
