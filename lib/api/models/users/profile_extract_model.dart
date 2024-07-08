import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_extract_model.g.dart';

part 'profile_extract_model.freezed.dart';

@freezed
class ProfileExtractModel with _$ProfileExtractModel {
  factory ProfileExtractModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "first_name") required String firstName,
    @JsonKey(name: "last_name") required String lastName,
    @JsonKey(name: "image") required String image,
    @JsonKey(name: "phone") required String phone,
    @JsonKey(name: "email") required String email,
    @JsonKey(name: "labels") required List<String> labels,
    @JsonKey(name: "tags") required List<String> tags,
    @JsonKey(name: "address") required String address,
    @JsonKey(name: "presentation") required String presentation,
    @JsonKey(name: "birth_day") required String birthDay,
    @JsonKey(name: "created_at") required String createdAt,
    @JsonKey(name: "activated_at") required String activatedAt,
    @JsonKey(name: "updated_at") required String updatedAt,
    @JsonKey(name: "last_login_at") required String lastLoginAt,
  }) = _ProfileExtractModel;

  factory ProfileExtractModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileExtractModelFromJson(json);
}
