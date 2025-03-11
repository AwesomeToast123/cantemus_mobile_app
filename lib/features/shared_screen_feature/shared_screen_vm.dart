import 'dart:ui';
import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/shared/shared_extract_model.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class SharedScreenVmFactory
    extends VmFactory<AppState, SharedScreenConnector, SharedBodyVm> {
  @override
  fromStore() => SharedBodyVm(
        extractShared: _sharedResult(),
        onDelete: () => dispatchSync(ClearSearchedEventAction()),
        onSearch: (query) => dispatchSync(SearchEventsAction(query: query)),
        sharedSearch: state.sharedSearch,
        onRefresh: () => _refreshResult(),
   );

  Async<List<SharedExtractModel>> _sharedResult() {
    return Async(state.extractSharedItems);
  }

  Async<List<SharedExtractModel>> _refreshResult() {
    return Async(state.extractSharedItems);
  }
}

class SharedBodyVm extends Vm {
  SharedBodyVm({
    required this.onSearch,
    required this.extractShared,
    required this.onDelete,
    required this.sharedSearch,
    this.onRefresh,

  }) : super(equals: [extractShared, sharedSearch]);

  final Async<List<SharedExtractModel>> extractShared;
  final VoidCallback onDelete;
  final List<SharedExtractModel> sharedSearch;
  final Function(String) onSearch;
  final Function()? onRefresh;
}
