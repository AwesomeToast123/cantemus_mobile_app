import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_extract_model.g.dart';
part 'file_extract_model.freezed.dart';

@freezed
class FileExtractModel with _$FileExtractModel {

  factory FileExtractModel({
    @JsonKey(name: "uid") required String uuid,
    @JsonKey(name: "title") required String fileTitle,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "owner") required String owner,
    @JsonKey(name: "type") required int type,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "bookletsQty") int? bookletsQty,
    @JsonKey(name: "color") int? color,
    @JsonKey(name: "lyrics") required List<String> lyrics,
    @JsonKey(name: "composer") required List<String> composer,
    @JsonKey(name: "arranger") required List<String> arranger,
    @JsonKey(name: "labels") required List<String> labels,
    @JsonKey(name: "tags") required List<String> tags,
  }) = _FileExtractModel;

  factory FileExtractModel.fromJson(Map<String, dynamic> json) => _$FileExtractModelFromJson(json);
}