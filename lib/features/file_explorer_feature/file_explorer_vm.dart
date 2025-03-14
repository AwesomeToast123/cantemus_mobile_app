import 'dart:ui';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FileExplorerVmFactory
    extends VmFactory<AppState, FileExplorerConnector, FileExplorerVm> {
  @override
  fromStore() => FileExplorerVm(
        extractFile: _fileResult(),
        onDelete: () => dispatchSync(ClearSearchedEventAction()),
        fileSearch: state.fileSearch,
        onSearch: (query) => dispatchSync(SearchEventsAction(query: query)),
      );

  Async<List<FileExtractModel>> _fileResult() {
    return Async(state.extractFile);
  }
}

class FileExplorerVm extends Vm {
  FileExplorerVm({
    required this.extractFile,
    required this.onDelete,
    required this.fileSearch,
    required this.onSearch,
  }) : super(equals: [extractFile]);

  final Async<List<FileExtractModel>> extractFile;
  final VoidCallback onDelete;
  final List<FileExtractModel> fileSearch;
  final Function(String) onSearch;
}
