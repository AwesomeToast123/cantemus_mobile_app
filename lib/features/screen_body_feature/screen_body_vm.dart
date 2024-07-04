import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/features/screen_body_feature/screen_body_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class ScreenBodyVmFactory
    extends VmFactory<AppState, ScreenBodyConnector, ScreenBodyVm> {
  @override
  fromStore() => ScreenBodyVm(
        eventDetail: _eventDetail(),
        filterEvents: state.filterEvents,
        extractEvents: _eventResult(),
      );

  Async<List<EventModel>> _eventDetail() {
    return Async(state.events);
  }

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class ScreenBodyVm extends Vm {
  ScreenBodyVm({
    required this.extractEvents,
    required this.eventDetail,
    required this.filterEvents,
  }) : super(equals: [eventDetail, filterEvents, extractEvents]);

  final Async<List<EventModel>> eventDetail;
  final List<EventModel> filterEvents;
  final Async<List<EventExtractModel>> extractEvents;
}
