import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_extract_model.g.dart';
part 'file_extract_model.freezed.dart';

@freezed
class FileExtractModel with _$FileExtractModel {

  factory FileExtractModel({
    @JsonKey(name: "uid") required String uuid,
    @JsonKey(name: "type") int? type,
    @JsonKey(name: "title") String? fileTitle,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "owner") String? owner,
    @JsonKey(name: "description") String? description,
    @JsonKey(name: "lyrics") List<String>? lyrics,
    @JsonKey(name: "composer")  List<String>? composer,
    @JsonKey(name: "arranger") List<String>? arranger,
    @JsonKey(name: "labels") List<String>? labels,
    @JsonKey(name: "tags") List<String>? tags,
  }) = _FileExtractModel;

  factory FileExtractModel.fromJson(Map<String, dynamic> json) => _$FileExtractModelFromJson(json);
}