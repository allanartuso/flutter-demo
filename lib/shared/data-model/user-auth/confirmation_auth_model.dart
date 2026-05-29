import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class ConfirmationAuthModel extends Equatable implements Dto {
  final String text;

  const ConfirmationAuthModel({
    required this.text,
  });

  ConfirmationAuthModel copyWith({
    String? text,
  }) {
    return ConfirmationAuthModel(
      text: text ?? this.text,
    );
  }

  @override
  factory ConfirmationAuthModel.fromJson(Map<String, dynamic> json) =>
      _$ConfirmationAuthModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ConfirmationAuthModelToJson(this);

  @override
  List<Object?> get props => [text];
}

ConfirmationAuthModel _$ConfirmationAuthModelFromJson(
        Map<String, dynamic> json) =>
    ConfirmationAuthModel(
      text: json['text'] as String,
    );

Map<String, dynamic> _$ConfirmationAuthModelToJson(
        ConfirmationAuthModel instance) =>
    <String, dynamic>{
      'text': instance.text,
    };
