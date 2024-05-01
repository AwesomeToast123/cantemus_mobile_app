import 'package:freezed_annotation/freezed_annotation.dart';

part 'remove_guest_params_model.g.dart';

part 'remove_guest_params_model.freezed.dart';

@freezed
class RemoveGuestParamsModel with _$RemoveGuestParamsModel {
  factory RemoveGuestParamsModel({
    @JsonKey(name: "event") required String eventUuid,
    @JsonKey(name: "list") required List<String> list,
  }) = _RemoveGuestParamsModel;

  factory RemoveGuestParamsModel.fromJson(Map<String, dynamic> json) =>
      _$RemoveGuestParamsModelFromJson(json);
}
