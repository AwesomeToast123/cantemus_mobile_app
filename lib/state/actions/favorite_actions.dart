import 'dart:async';
import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FavoriteEventAction extends LoadingAction {
  FavoriteEventAction({required super.actionKey});

  @override
  FutureOr<AppState?> reduce() async {
    await ApiService().favoriteApi.getFavoritePost(offset: 0, limit: 25);
    return state.copyWith();
  }
}

class SearchFavoritesAction extends ReduxAction<AppState> {
  SearchFavoritesAction({required this.query});

  final String query;

  @override
  AppState reduce() {
    final filterFavorites = state.extractEvents
        .where((element) => element.eventTitle.contains(query))
        .toList();
    return state.copyWith(eventSearch: filterFavorites);
  }
}

class ClearSearchedFavoriteAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventSearch: List.empty());
}

class DisposeFavoriteAction extends ReduxAction<AppState> {
  @override
  AppState reduce() => state.copyWith(eventDetail: null);
}
