import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class ResetPasswordAuthModel extends Equatable implements Dto {
  final String username;
  final String code;
  final String newPassword;

  const ResetPasswordAuthModel({
    required this.username,
    required this.code,
    required this.newPassword,
  });

  ResetPasswordAuthModel copyWith({
    String? username,
    String? code,
    String? newPassword,
  }) {
    return ResetPasswordAuthModel(
      username: username ?? this.username,
      code: code ?? this.code,
      newPassword: newPassword ?? this.newPassword,
    );
  }

  @override
  factory ResetPasswordAuthModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordAuthModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ResetPasswordAuthModelToJson(this);

  @override
  List<Object?> get props => [username, code, newPassword];
}

ResetPasswordAuthModel _$ResetPasswordAuthModelFromJson(
        Map<String, dynamic> json) =>
    ResetPasswordAuthModel(
      username: json['username'] as String,
      code: json['code'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$ResetPasswordAuthModelToJson(
        ResetPasswordAuthModel instance) =>
    <String, dynamic>{
      'username': instance.username,
      'code': instance.code,
      'newPassword': instance.newPassword,
    };
