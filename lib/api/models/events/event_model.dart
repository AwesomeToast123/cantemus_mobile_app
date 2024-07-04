import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.g.dart';
part 'event_model.freezed.dart';

@freezed
class EventModel with _$EventModel {
  factory EventModel({
    @JsonKey(name: "uuid") required String uuid,
    @JsonKey(name: "title") required String eventTitle,
    @JsonKey(name: "comment") required String eventComment,
    @JsonKey(name: "image") required String uriImage,
    @JsonKey(name: "location") required String eventLocation,
    @JsonKey(name: "qty") required int qty,
    @JsonKey(name: "labels") required List<String> eventLabels,
    @JsonKey(name: "tags") required List<String> eventTags,
    @JsonKey(name: "color") required int color,
    @JsonKey(name: "beginAt") required String beginAtEvent,
    @JsonKey(name: "createdAt") required String createAt,
    @JsonKey(name: "updatedAt") required String updatedAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}
