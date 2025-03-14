import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_screen.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_vm.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class FileExplorerConnector extends StatelessWidget {
  const FileExplorerConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, FileExplorerVm>(
      vm: () => FileExplorerVmFactory(),
      onInit: (store) => store.dispatchAndWait(GetEventAction(actionKey: '')),
      builder: (context, vm) => FileExplorerScreen(
        fileResult: vm.extractFile,
        onDeleteInput: vm.onDelete,
        onSearchFile: vm.onSearch,
        searchedFile: vm.fileSearch,
        isConnected: true,
        key: key,
      ),
    );
  }
}
