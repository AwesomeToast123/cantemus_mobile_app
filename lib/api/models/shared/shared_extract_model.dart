import 'package:cantemus_mobile/api/handler/authentication_api.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_extract_model.g.dart';
part 'shared_extract_model.freezed.dart';

@freezed
class SharedExtractModel with _$SharedExtractModel {

  factory SharedExtractModel({
    @JsonKey(name: "uid") required String uuid,
    @JsonKey(name: "title") required String shareTitle,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "bookletsQty") int? qty,
    @JsonKey(name: "color") int? color,
    @JsonKey(name: "lyrics") required List<String> lyrics,
    @JsonKey(name: "composer") required List<String> composer,
    @JsonKey(name: "arranger") required List<String> arranger,
    @JsonKey(name: "labels") required List<String> labels,
    @JsonKey(name: "tags") required List<String> tags,
  }) = _SharedExtractModel;

  factory SharedExtractModel.fromJson(Map<String, dynamic> json) => _$SharedExtractModelFromJson(json);
}