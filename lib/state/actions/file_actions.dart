
import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FileAction extends LoadingAction {

  static const key = "get-events-action";

  FileAction({required super.actionKey});

  @override
  FutureOr<AppState?> reduce() async {
    final file = await ApiService().eventApi.getEventPost(offset: 0, limit: 25);
    return state.copyWith(extractEvents: file);
  }
}

class SearchFileAction extends ReduxAction<AppState> {
  SearchFileAction({required this.query});

  final String query;

  @override
  FutureOr<AppState?> reduce() {
    final filterFile = state.extractEvents
        .where((element) => element.eventTitle.contains(query))
        .toList();
    return state.copyWith(extractEvents: filterFile);
  }
}

class ClearSearchedFileAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventSearch: List.empty());
}

class DisposeFileDetailAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventDetail: null);
}