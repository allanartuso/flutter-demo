import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class UserAuth extends Equatable implements Dto {
  final String username;
  final String password;

  const UserAuth({
    required this.username,
    required this.password,
  });

  UserAuth copyWith({
    String? username,
    String? password,
  }) {
    return UserAuth(
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  @override
  factory UserAuth.fromJson(Map<String, dynamic> json) =>
      _$UserAuthFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserAuthToJson(this);

  @override
  List<Object?> get props => [username, password];
}

UserAuth _$UserAuthFromJson(Map<String, dynamic> json) => UserAuth(
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$UserAuthToJson(UserAuth instance) => <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
    };
