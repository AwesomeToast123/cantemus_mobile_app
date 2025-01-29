import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';


class SharedAction extends LoadingAction {
  SharedAction({required super.actionKey});

  @override
  FutureOr<AppState?> reduce() {
    throw UnimplementedError();
  }
}

class SearchSharedAction extends ReduxAction<AppState> {
  SearchSharedAction({required this.query});
  final String query;

  @override
  AppState reduce() {
    final filterShared = state.extractEvents
        .where((element) => element.eventTitle.contains(query))
        .toList();
    return state.copyWith(eventSearch: filterShared);
  }
}

class ClearSearchedSharedAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventSearch: List.empty());
}

class RefreshSharedAction extends ReduxAction<AppState> {

  @override
  FutureOr<AppState?> reduce() async {
    await Future.delayed(const Duration(seconds: 2));

    throw UnimplementedError();
  }
}

class DisposeSearchedSharedAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventDetail: null);
}
