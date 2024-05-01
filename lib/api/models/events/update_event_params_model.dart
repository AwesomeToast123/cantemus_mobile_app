import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_event_params_model.g.dart';

part 'update_event_params_model.freezed.dart';

@freezed
class UpdateEventModelParams with _$UpdateEventModelParams {
  factory UpdateEventModelParams({
    @JsonKey(name: "event") required String eventUuid,
    @JsonKey(name: "item") required EventModel item,
  }) = _UpdateEventModelParams;

  factory UpdateEventModelParams.fromJson(Map<String, dynamic> json) =>
      _$UpdateEventModelParamsFromJson(json);
}
