import 'package:cantemus_mobile/api/models/events/event_invite_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_invite_model.g.dart';

part 'event_invite_model.freezed.dart';

@freezed
class EventInviteModel with _$EventInviteModel {
  factory EventInviteModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<EventInviteParamsModel> params,
  }) = _EventInviteModel;

  factory EventInviteModel.fromJson(Map<String, dynamic> json) =>
      _$EventInviteModelFromJson(json);
}
