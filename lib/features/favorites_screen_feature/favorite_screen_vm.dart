import 'dart:ui';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/favorites/favorite_extract_model.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FavoriteScreenVmFactory
    extends VmFactory<AppState, FavoriteScreenConnector, FavoriteScreenVm> {
  @override
  fromStore() => FavoriteScreenVm(
        extractFavorite: _favoriteResult(),
        onDelete: () => dispatchSync(ClearSearchedEventAction()),
        favoriteSearch: state.favoriteSearch,
        onSearch: (query) => dispatchSync(SearchEventsAction(query: query)),
      );

  Async<List<FavoriteExtractModel>> _favoriteResult() {
    return Async(state.favoriteList);
  }
}

class FavoriteScreenVm extends Vm {
  FavoriteScreenVm({
    required this.extractFavorite,
    required this.onDelete,
    required this.favoriteSearch,
    required this.onSearch,
  }) : super(equals: [extractFavorite]);
  final Async<List<FavoriteExtractModel>> extractFavorite;
  final VoidCallback onDelete;
  final List<FavoriteExtractModel> favoriteSearch;
  final Function(String) onSearch;
}
