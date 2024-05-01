import 'package:freezed_annotation/freezed_annotation.dart';

part 'sent_notifications_params_model.g.dart';

part 'sent_notifications_params_model.freezed.dart';

@freezed
class SentNotificationsParamsModel with _$SentNotificationsParamsModel {
  factory SentNotificationsParamsModel({
    @JsonKey(name: "login") required String login,
    @JsonKey(name: "pass") required String pass,
  }) = _SentNotficationsParamsModel;

  factory SentNotificationsParamsModel.fromJson(Map<String, dynamic> json) =>
      _$SentNotificationsParamsModelFromJson(json);
}
