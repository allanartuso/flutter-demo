import 'package:flutter_application_1/shared/data-model/common/base_model.dart';

const defaultPage = 1;
const defaultPageSize = 10;

/// The options required to make a resource request for paged resources.
/// This defines which page and how many resources per page to return.
class PagingOptions implements Dto {
  final int page;
  final int pageSize;

  const PagingOptions({
    this.page = defaultPage,
    this.pageSize = defaultPageSize,
  });

  @override
  Map<String, dynamic> toJson() => _$PagingOptionsToJson(this);
}

Map<String, dynamic> _$PagingOptionsToJson(PagingOptions instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
    };
