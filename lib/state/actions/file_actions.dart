
import 'dart:async';
import 'dart:io';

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
    final file = await ApiService().itemCreateApi.getItem(offset: 0, limit: 25);
    return state.copyWith(extractFile: file);
  }
}

class CheckConnectionAction extends ReduxAction<AppState> {
  @override
  Future<AppState> reduce() async {
    // TODO: implement reduce
    var result = await Connectivity().checkConnectivity();
    bool connected;

    if(ConnectivityResult.mobile != false){
      connected = true;
    } else if(ConnectivityResult.wifi != false){
      connected = true;
    } else if(ConnectivityResult.ethernet != false) {
      connected = true;
    } else {
      print("Could not connect to internet");
      connected = false;
    }

    /*
    bool connected = result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi;
     */


    print(connected);

    return state.copyWith(isConnected: connected);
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