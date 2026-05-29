// ignore_for_file: constant_identifier_names

import 'package:flutter_application_1/shared/data-model/common/base_model.dart';

enum SortingDirection {
  ASC,
  DESC,
  NONE,
}

const defaultSortingOrder = SortingDirection.ASC;

/// Defines the sorting criterion for a single resource field.
/// Name and sorting order are required.
abstract class SortingField implements Dto {
  final String field;
  final SortingDirection direction;

  const SortingField(
      {required this.field, this.direction = defaultSortingOrder});

  @override
  Map<String, dynamic> toJson() => _$SortingFieldToJson(this);
}

Map<String, dynamic> _$SortingFieldToJson(SortingField instance) =>
    <String, dynamic>{
      'field': instance.field,
      'direction': instance.direction.name,
    };
