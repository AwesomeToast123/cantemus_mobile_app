import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_params_model.g.dart';

part 'user_params_model.freezed.dart';

@freezed
class UserParamsModel with _$UserParamsModel {
  factory UserParamsModel({
    @JsonKey(name: "first_name") required String firstName,
    @JsonKey(name: "last_name") required String lastName,
    @JsonKey(name: "phone") required String phoneNumber,
    @JsonKey(name: "voice_part") required String voicePart,
    @JsonKey(name: "address") required String address,
    @JsonKey(name: "birth_at") required String birthDate,
    @JsonKey(name: "presentation") required String presentation,
    @JsonKey(name: "labels") List<String>? labels,
    @JsonKey(name: "tags") List<String>? tags,
  }) = _UserParamsModel;

  factory UserParamsModel.fromJson(Map<String, dynamic> json) =>
      _$UserParamsModelFromJson(json);
}
