import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_page_model.g.dart';

part 'events_page_model.freezed.dart';

@freezed
class EventsPageModel with _$EventsPageModel {
  factory EventsPageModel({
    @JsonKey(name: "count") required int count,
    @JsonKey(name: "offset") required int offset,
  }) = _EventsPageModel;

  factory EventsPageModel.fromJson(Map<String, dynamic> json) =>
      _$EventsPageModelFromJson(json);
}
