import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class UserContextData extends Equatable implements Dto {
  final String id;
  final String username;

  const UserContextData({
    required this.id,
    required this.username,
  });

  UserContextData copyWith({String? id, String? username}) {
    return UserContextData(
      id: id ?? this.id,
      username: username ?? this.username,
    );
  }

  @override
  factory UserContextData.fromJson(Map<String, dynamic> json) =>
      _$UserAuthFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserAuthToJson(this);

  @override
  List<Object?> get props => [id, username];
}

UserContextData _$UserAuthFromJson(Map<String, dynamic> json) =>
    UserContextData(
      id: json['id'] as String,
      username: json['username'] as String,
    );

Map<String, dynamic> _$UserAuthToJson(UserContextData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
    };
