import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
@JsonSerializable()
class Coordinates extends Equatable implements Dto {
  final String? id;
  final double lat;
  final double lng;

  const Coordinates({
    this.id,
    required this.lat,
    required this.lng,
  });

  Coordinates copyWith({String? id, final double? lat, final double? lng}) {
    return Coordinates(
      id: id ?? this.id,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  @override
  factory Coordinates.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CoordinatesToJson(this);

  @override
  List<Object?> get props => [
        id,
        lat,
        lng,
      ];
}

Coordinates _$CoordinatesFromJson(Map<String, dynamic> json) {
  return Coordinates(
    id: json['id'] == null ? null : json['id'] as String,
    lat: json['lat'] as double,
    lng: json['lng'] as double,
  );
}

Map<String, dynamic> _$CoordinatesToJson(Coordinates instance) {
  if (instance.id == null) {
    return <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};
  }

  return <String, dynamic>{
    'id': instance.id,
    'lat': instance.lat,
    'lng': instance.lng,
  };
}
