import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_result_model.g.dart';

part 'event_result_model.freezed.dart';

@freezed
class EventResultModel with _$EventResultModel {
  factory EventResultModel({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "result") List<EventExtractModel>? events,
  }) = _EventResultModel;

  factory EventResultModel.fromJson(Map<String, dynamic> json) =>
      _$EventResultModelFromJson(json);
}
