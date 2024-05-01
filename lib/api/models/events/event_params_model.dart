import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_params_model.g.dart';

part 'event_params_model.freezed.dart';

@freezed
class EventParamsModel with _$EventParamsModel {
  factory EventParamsModel({
    @JsonKey(name: "params") required List<EventModel> params,
    @JsonKey(name: "id") required int id,
  }) = _EventParamsModel;

  factory EventParamsModel.fromJson(Map<String, dynamic> json) =>
      _$EventParamsModelFromJson(json);
}
