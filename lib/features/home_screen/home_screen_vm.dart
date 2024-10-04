import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class HomeScreenVmFactory
    extends VmFactory<AppState, HomeScreenConnector, HomeScreenVm> {
  @override
  fromStore() => HomeScreenVm(extractEvents: _eventResult());

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class HomeScreenVm extends Vm {
  HomeScreenVm({
    required this.extractEvents,
  }) : super(equals: [extractEvents]);

  final Async<List<EventExtractModel>> extractEvents;
}
