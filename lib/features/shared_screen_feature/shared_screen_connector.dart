import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/shared_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class SharedScreenConnector extends StatelessWidget {
  const SharedScreenConnector({super.key});
  
  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, SharedBodyVm>(
      vm: () => SharedScreenVmFactory(),
      onInit: (store) => store.dispatchAndWait(SharedAction(actionKey: '')),
      builder: (context, vm) => SharedScreen(
        eventResult: vm.extractShared,
        onDeleteInput: vm.onDelete,
        onSearchItem: vm.onSearch,
        searchedEvent: vm.sharedSearch,
        onRefresh: vm.onRefresh,
        isConnected: true,
        key: key,
      ),
    );
  }
}
