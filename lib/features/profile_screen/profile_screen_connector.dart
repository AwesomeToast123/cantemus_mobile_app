import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_display/profile_screen_content.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/profile_actions.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreenConnector extends StatelessWidget {
  const ProfileScreenConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector(
      onInit: (store) => store.dispatchAndWait(
          GetProfileAction(uuid: uuid.toString(), actionKey: '')),
      builder: (context, vm) => const ProfileScreenContent(),
      vm: () => ProfileScreenVmFactory(),
    );
  }
}
