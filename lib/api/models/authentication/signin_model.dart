import 'package:cantemus_mobile/api/models/authentication/param_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signin_model.freezed.dart';

part 'signin_model.g.dart';

@freezed
class SignInModel with _$SignInModel {
  factory SignInModel({
    @JsonKey(name: "params") required List<ParamModel> params,
    @JsonKey(name: "id") required int id,
  }) = _SignInModel;

  factory SignInModel.fromJson(Map<String, dynamic> json) =>
      _$SignInModelFromJson(json);
}
