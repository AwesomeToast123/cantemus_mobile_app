import 'package:cantemus_mobile/api/models/guest/guest_list_model_params.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'guest_list_model.g.dart';

part 'guest_list_model.freezed.dart';

@freezed
class GuestListModel with _$GuestListModel {
  factory GuestListModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<GuestListModelParams> params,
  }) = _GuestListModel;

  factory GuestListModel.fromJson(Map<String, dynamic> json) =>
      _$GuestListModelFromJson(json);
}
