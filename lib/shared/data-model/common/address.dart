import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class Address implements Dto {
  final String country;
  final String city;
  final String state;
  final String? street1;
  final String? street2;
  final String? zipCode;

  const Address({
    required this.country,
    required this.city,
    required this.state,
    this.street1,
    this.street2,
    this.zipCode,
  });

  @override
  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      country: json['country'],
      city: json['city'],
      state: json['state'],
      street1: json['street1'],
      street2: json['street2'],
      zipCode: json['zipCode'],
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'country': instance.country,
      'city': instance.city,
      'state': instance.state,
      'street1': instance.street1,
      'street2': instance.street2,
      'zipCode': instance.zipCode,
    };
