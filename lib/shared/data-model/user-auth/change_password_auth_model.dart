import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class ChangePasswordAuthModel extends Equatable implements Dto {
  final String currentPassword;
  final String newPassword;

  const ChangePasswordAuthModel({
    required this.currentPassword,
    required this.newPassword,
  });

  ChangePasswordAuthModel copyWith({
    String? currentPassword,
    String? newPassword,
  }) {
    return ChangePasswordAuthModel(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
    );
  }

  @override
  factory ChangePasswordAuthModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordAuthModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ChangePasswordAuthModelToJson(this);

  @override
  List<Object?> get props => [currentPassword, newPassword];
}

ChangePasswordAuthModel _$ChangePasswordAuthModelFromJson(
        Map<String, dynamic> json) =>
    ChangePasswordAuthModel(
      currentPassword: json['currentPassword'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$ChangePasswordAuthModelToJson(
        ChangePasswordAuthModel instance) =>
    <String, dynamic>{
      'currentPassword': instance.currentPassword,
      'newPassword': instance.newPassword,
    };
