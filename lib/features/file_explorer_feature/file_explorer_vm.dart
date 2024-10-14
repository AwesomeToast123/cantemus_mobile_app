import 'dart:ui';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FileExplorerVmFactory
    extends VmFactory<AppState, FileExplorerConnector, FileExplorerVm> {
  @override
  fromStore() => FileExplorerVm(
        extractEvents: _eventResult(),
        onDelete: () => dispatchSync(ClearSearchedEventAction()),
        eventSearch: state.eventSearch,
        onSearch: (query) => dispatchSync(SearchEventsAction(query: query)),
      );

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class FileExplorerVm extends Vm {
  FileExplorerVm({
    required this.extractEvents,
    required this.onDelete,
    required this.eventSearch,
    required this.onSearch,
  }) : super(equals: [extractEvents]);

  final Async<List<EventExtractModel>> extractEvents;
  final VoidCallback onDelete;
  final List<EventExtractModel> eventSearch;
  final Function(String) onSearch;
}
