import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class EventsScreenVmFactory
    extends VmFactory<AppState, EventsScreenConnector, EventsScreenVm> {
  @override
  fromStore() => EventsScreenVm(
        extractEvents: _eventResult(),
        refreshEvents: _eventResult(),
      );
  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class EventsScreenVm extends Vm {
  EventsScreenVm({
    required this.extractEvents,
    required this.refreshEvents,
  }) : super(equals: [extractEvents, refreshEvents]);

  final Async<List<EventExtractModel>> extractEvents;
  final Async<List<EventExtractModel>> refreshEvents;
}
