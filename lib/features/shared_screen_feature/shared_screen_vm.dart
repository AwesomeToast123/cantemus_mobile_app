import 'dart:ui';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class SharedScreenVmFactory
    extends VmFactory<AppState, SharedScreenConnector, SharedBodyVm> {
  @override
  fromStore() => SharedBodyVm(
        extractEvents: _eventResult(),
        onDelete: () => dispatchSync(ClearSearchedEventAction()),
        onSearch: (query) => dispatchSync(SearchEventsAction(query: query)),
        eventSearch: state.eventSearch,
        onRefresh: () => _refreshResult(),
   );

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }

  Async<List<EventExtractModel>> _refreshResult() {
    return Async(state.extractEvents);
  }
}

class SharedBodyVm extends Vm {
  SharedBodyVm({
    required this.onSearch,
    required this.extractEvents,
    required this.onDelete,
    required this.eventSearch,
    this.onRefresh,

  }) : super(equals: [extractEvents, eventSearch]);

  final Async<List<EventExtractModel>> extractEvents;
  final VoidCallback onDelete;
  final List<EventExtractModel> eventSearch;
  final Function(String) onSearch;
  final Function()? onRefresh;
}
