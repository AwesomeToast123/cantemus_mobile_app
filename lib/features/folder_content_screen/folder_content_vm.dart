import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FolderContentVmFactory
    extends VmFactory<AppState, FolderContentConnector, FolderContentVm> {
  @override
  fromStore() => FolderContentVm(extractEvents: _eventResult());

  Async<List<EventExtractModel>> _eventResult() {
    return Async(state.extractEvents);
  }
}

class FolderContentVm extends Vm {
  FolderContentVm({required this.extractEvents})
      : super(equals: [extractEvents]);

  final Async<List<EventExtractModel>> extractEvents;
}
