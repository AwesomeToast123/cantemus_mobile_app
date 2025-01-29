import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class GetEventAction extends LoadingAction {
  static const key = "get-events-action";

  GetEventAction({required super.actionKey});

  @override
  Future<AppState> reduce() async {
    final events = await ApiService().eventApi.getEventPost(offset: 0, limit: 25);
    return state.copyWith(extractEvents: events);
  }
}

class RefreshEventsAction extends ReduxAction<AppState>{
  @override
  FutureOr<AppState?> reduce() async {
    await Future.delayed(const Duration(seconds: 2));

    final events = await ApiService().eventApi.getEventPost(offset: 0, limit: 25);
    return state.copyWith(extractEvents: events);
  }
}

class SearchEventsAction extends ReduxAction<AppState> {
  SearchEventsAction({required this.query});

  final String query;

  @override
  AppState reduce() {
    final filterEvents = state.extractEvents
        .where((element) => element.eventTitle.contains(query))
        .toList();
    return state.copyWith(extractEvents: filterEvents);
  }
}

class ClearSearchedEventAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventSearch: List.empty());
}

class DisposeEventDetailAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventDetail: null);
}
