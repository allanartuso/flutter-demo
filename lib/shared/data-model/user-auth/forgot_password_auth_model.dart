import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class ForgotPasswordAuthModel extends Equatable implements Dto {
  final String username;

  const ForgotPasswordAuthModel({
    required this.username,
  });

  ForgotPasswordAuthModel copyWith({
    String? username,
  }) {
    return ForgotPasswordAuthModel(
      username: username ?? this.username,
    );
  }

  @override
  factory ForgotPasswordAuthModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordAuthModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ForgotPasswordAuthModelToJson(this);

  @override
  List<Object?> get props => [username];
}

ForgotPasswordAuthModel _$ForgotPasswordAuthModelFromJson(
        Map<String, dynamic> json) =>
    ForgotPasswordAuthModel(
      username: json['username'] as String,
    );

Map<String, dynamic> _$ForgotPasswordAuthModelToJson(
        ForgotPasswordAuthModel instance) =>
    <String, dynamic>{
      'username': instance.username,
    };
