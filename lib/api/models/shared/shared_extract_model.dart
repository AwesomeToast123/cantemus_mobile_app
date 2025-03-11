import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_extract_model.g.dart';
part 'shared_extract_model.freezed.dart';


@freezed
class SharedExtractModel with _$SharedExtractModel {
  
  factory SharedExtractModel({
    @JsonKey(name: "uuid") required String uuid,
    @JsonKey(name: "title") required String eventTitle,
    @JsonKey(name: "comment") required String eventComment,
    @JsonKey(name: "image") required String uriImage,
    @JsonKey(name: "location") required String eventLocation,
    @JsonKey(name: "qty") int? qty,
    @JsonKey(name: "color") int? color,
    @JsonKey(name: "beginAt") required String beginAtEvent,
    @JsonKey(name: "createdAt") required String createAt,
    @JsonKey(name: "updatedAt") required String updatedAt,
  }) = _SharedExtractModel;

  factory SharedExtractModel.fromJson(Map<String, dynamic> json) => _$SharedExtractModelFromJson(json);
}