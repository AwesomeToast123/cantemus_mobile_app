import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FavoriteScreenVmFactory
    extends VmFactory<AppState, FavoriteScreenConnector, FavoriteScreenVm> {
  @override
  fromStore() => FavoriteScreenVm(extractEvents: _eventResult());

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class FavoriteScreenVm extends Vm {
  FavoriteScreenVm({
    required this.extractEvents,
  }) : super(equals: [extractEvents]);
  final Async<List<EventExtractModel>> extractEvents;
}
