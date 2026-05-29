import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class GoogleUserAuth extends Equatable implements Dto {
  final String accessToken;
  final String? idToken;

  const GoogleUserAuth({
    required this.accessToken,
    this.idToken,
  });

  GoogleUserAuth copyWith({
    String? accessToken,
    String? idToken,
  }) {
    return GoogleUserAuth(
      accessToken: accessToken ?? this.accessToken,
      idToken: idToken ?? this.idToken,
    );
  }

  @override
  factory GoogleUserAuth.fromJson(Map<String, dynamic> json) =>
      _$GoogleUserAuthFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$GoogleUserAuthToJson(this);

  @override
  List<Object?> get props => [accessToken, idToken];
}

GoogleUserAuth _$GoogleUserAuthFromJson(Map<String, dynamic> json) =>
    GoogleUserAuth(
      accessToken: json['accessToken'] as String,
      idToken: json['idToken'] == null ? null : (json['idToken'] as String),
    );

Map<String, dynamic> _$GoogleUserAuthToJson(GoogleUserAuth instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'idToken': instance.idToken,
    };
