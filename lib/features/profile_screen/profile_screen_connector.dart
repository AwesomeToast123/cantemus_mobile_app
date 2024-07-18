import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_display/profile_screen_display.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/profile_actions.dart';
import 'package:flutter/material.dart';

class ProfileScreenConnector extends StatelessWidget {
  const ProfileScreenConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector(
      onInit: (store) => store.dispatchAndWait(GetProfileAction(actionKey: '')),
      vm: () => ProfileScreenVmFactory(),
      builder: (context, vm) => const ProfileScreenDisplay(),
    );
  }
}
