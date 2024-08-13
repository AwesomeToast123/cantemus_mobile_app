import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_display/profile_screen.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/profile_actions.dart';
import 'package:flutter/material.dart';

class ProfileScreenConnector extends StatelessWidget {
  const ProfileScreenConnector({
    required this.isGuest,
    super.key,
  });

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    return StoreConnector(
      onInit: (store) => store.dispatchAndWait(GetProfileAction(actionKey: '')),
      vm: () => ProfileScreenVmFactory(),
      builder: (context, vm) => ProfileScreen(isGuest: isGuest),
    );
  }
}
