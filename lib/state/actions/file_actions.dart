
import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class FileAction extends LoadingAction {

  static const key = "get-file-action";

  FileAction({required super.actionKey});

  @override
  Future<AppState> reduce() async {

    var result = await Connectivity().checkConnectivity();

    bool connected = result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi;

    final file = await ApiService().itemCreateApi.getItem(offset: 0, limit: 25);
    return state.copyWith(extractFile: file, isConnected: connected);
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