import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_extract_model.g.dart';

part 'profile_extract_model.freezed.dart';

@freezed
class ProfileExtractModel with _$ProfileExtractModel {
  factory ProfileExtractModel({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "first_name") String? firstName,
    @JsonKey(name: "last_name") String? lastName,
    @JsonKey(name: "image") String? image,
    @JsonKey(name: "phone") String? phone,
    @JsonKey(name: "email") String? email,
    @JsonKey(name: "labels") List<String>? labels,
    @JsonKey(name: "tags") List<String>? tags,
    @JsonKey(name: "address") String? address,
    @JsonKey(name: "presentation") String? presentation,
    @JsonKey(name: "birth_day") String? birthDay,
    @JsonKey(name: "created_at") String? createdAt,
    @JsonKey(name: "activated_at") String? activatedAt,
    @JsonKey(name: "updated_at") String? updatedAt,
    @JsonKey(name: "last_login_at") String? lastLoginAt,
  }) = _ProfileExtractModel;

  factory ProfileExtractModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileExtractModelFromJson(json);
}
