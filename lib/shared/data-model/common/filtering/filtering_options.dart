// ignore_for_file: constant_identifier_names

import 'package:flutter_application_1/shared/data-model/common/base_model.dart';

enum SearchLogic {
  AND,
  OR,
}

const defaultFilteringLogic = SearchLogic.AND;

enum SearchOperator {
  EQUAL_UNACCENT,
  EQUAL,
  NOT_EQUAL,
  LESS_THAN,
  LESS_THAN_OR_EQUAL,
  GREATER_THAN,
  GREATER_THAN_OR_EQUAL,
  STARTS_WITH,
  ENDS_WITH,
  CONTAINS,
}

const defaultFilteringOperator = SearchOperator.EQUAL;

abstract class SearchItem implements Dto {
  bool isCriterion();
  bool isComposite();
}

class SearchField implements SearchItem {
  final String field;
  final String value;
  final SearchOperator operator;

  SearchField({
    required this.field,
    required this.value,
    required this.operator,
  });

  @override
  bool isCriterion() {
    return true;
  }

  @override
  bool isComposite() {
    return false;
  }

  @override
  Map<String, dynamic> toJson() => _$SearchFieldToJson(this);
}

Map<String, dynamic> _$SearchFieldToJson(SearchField instance) =>
    <String, dynamic>{
      'field': instance.field,
      'value': instance.value,
      'operator': instance.operator.name,
    };

class SearchOptions implements SearchItem {
  final List<SearchItem> filters;
  final SearchLogic logic;

  const SearchOptions({
    this.filters = const [],
    this.logic = defaultFilteringLogic,
  });

  @override
  bool isCriterion() {
    return false;
  }

  @override
  bool isComposite() {
    return true;
  }

  @override
  Map<String, dynamic> toJson() => _$SearchOptionsToJson(this);
}

Map<String, dynamic> _$SearchOptionsToJson(SearchOptions instance) =>
    <String, dynamic>{
      'filters': instance.filters.map((e) => e.toJson()).toList(),
      'logic': instance.logic.name,
    };
