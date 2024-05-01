import 'package:cantemus_mobile/api/models/guest/remove_guest_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'remove_guest_model.g.dart';

part 'remove_guest_model.freezed.dart';

@freezed
class RemoveGuestModel with _$RemoveGuestModel {
  factory RemoveGuestModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<RemoveGuestParamsModel> params,
  }) = _RemoveGuestModel;

  factory RemoveGuestModel.fromJson(Map<String, dynamic> json) =>
      _$RemoveGuestModelFromJson(json);
}
