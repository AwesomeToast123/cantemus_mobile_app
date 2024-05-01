import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_invite_params_model.g.dart';

part 'event_invite_params_model.freezed.dart';

@freezed
class EventInviteParamsModel with _$EventInviteParamsModel {
  factory EventInviteParamsModel({
    @JsonKey(name: "users") required List<String> users,
    @JsonKey(name: "event") required String eventUuid,
  }) = _EventInviteParamsModel;

  factory EventInviteParamsModel.fromJson(Map<String, dynamic> json) =>
      _$EventInviteParamsModelFromJson(json);
}
