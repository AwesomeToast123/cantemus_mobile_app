import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_extract_model.g.dart';
part 'favorite_extract_model.freezed.dart';

@freezed
class FavoriteExtractModel with _$FavoriteExtractModel{

  factory FavoriteExtractModel({
    @JsonKey(name: "uid") required String uuid,
    @JsonKey(name: "title") required String favoriteTitle,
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
  }) = _FavoriteExtractModel;

  factory FavoriteExtractModel.fromJson(Map<String, dynamic> json) => _$FavoriteExtractModelFromJson(json);
}