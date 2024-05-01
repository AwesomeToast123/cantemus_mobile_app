import 'package:cantemus_mobile/api/models/events/events_page_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'guest_list_model_params.g.dart';

part 'guest_list_model_params.freezed.dart';

@freezed
class GuestListModelParams with _$GuestListModelParams {
  factory GuestListModelParams({
    @JsonKey(name: "event") required String eventUuid,
    @JsonKey(name: "page") required EventsPageModel page,
  }) = _GuestListModelParams;

  factory GuestListModelParams.fromJson(Map<String, dynamic> json) =>
      _$GuestListModelParamsFromJson(json);
}
