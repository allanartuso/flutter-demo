import 'package:flutter_application_1/shared/data-model/user-auth/user_context_data_model.dart';
import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class UserContext extends Equatable implements Dto {
  final String accessToken;
  final UserContextData user;

  const UserContext({
    required this.accessToken,
    required this.user,
  });

  UserContext copyWith({String? accessToken, UserContextData? user}) {
    return UserContext(
      accessToken: accessToken ?? this.accessToken,
      user: user ?? this.user,
    );
  }

  @override
  factory UserContext.fromJson(Map<String, dynamic> json) =>
      _$UserContextFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserContextToJson(this);

  @override
  List<Object?> get props => [accessToken, user];
}

UserContext _$UserContextFromJson(Map<String, dynamic> json) => UserContext(
      accessToken: json['accessToken'] as String,
      user: UserContextData.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserContextToJson(UserContext instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'user': instance.user.toJson(),
    };
