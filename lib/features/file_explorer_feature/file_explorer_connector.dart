import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_screen.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_vm.dart';
import 'package:cantemus_mobile/state/actions/file_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class FileExplorerConnector extends StatelessWidget {
  const FileExplorerConnector({
    required this.isConnected,
    super.key,
  });

  final bool isConnected;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, FileExplorerVm>(
      vm: () => FileExplorerVmFactory(),
      onInit: (store) => store.dispatchAndWait(FileAction(actionKey: '')),
      builder: (context, vm) => FileExplorerScreen(
        fileResult: vm.extractFile,
        onDeleteInput: vm.onDelete,
        onSearchFile: vm.onSearch,
        searchedFile: vm.fileSearch,
        isConnected: isConnected,
        key: key,
      ),
    );
  }
}
