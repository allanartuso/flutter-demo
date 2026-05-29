import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/data-model/common/filtering/filtering_options.dart';
import 'package:flutter_application_1/shared/data-model/common/paging_options.dart';
import 'package:flutter_application_1/shared/data-model/common/sorting_options.dart';
import 'package:meta/meta.dart';

class RequestOptions<Params extends Dto> implements Dto {
  final PagingOptions pageOptions;
  final List<SortingField> sortOptions;
  final SearchOptions searchOptions;
  final Params? requestParameters;

  const RequestOptions({
    required this.pageOptions,
    required this.sortOptions,
    required this.searchOptions,
    this.requestParameters,
  });

  @factory
  static RequestOptions<T> defaultRequestOptions<T extends Dto>() {
    return const RequestOptions(
      pageOptions: PagingOptions(),
      sortOptions: [],
      searchOptions: SearchOptions(),
    );
  }

  @override
  Map<String, dynamic> toJson() => _$RequestOptionsToJson(this);
}

Map<String, dynamic> _$RequestOptionsToJson<Params extends Dto>(
        RequestOptions<Params> instance) =>
    <String, dynamic>{
      'pageOptions': instance.pageOptions.toJson(),
      'sortOptions': instance.sortOptions.map((e) => e.toJson()).toList(),
      'searchOptions': instance.searchOptions.toJson(),
      'requestParameters': instance.requestParameters?.toJson(),
    };
