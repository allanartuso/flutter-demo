import 'package:dio/dio.dart' hide RequestOptions;
import 'package:flutter_application_1/shared/data-model/common/filtering/request_options.dart';
import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/data-access/rest/rest_service.dart';

abstract class ListRepository<DTO, PARAMS extends Dto> {
  final String _url;
  final HttpService _httpService;
  final DTO Function(Map<String, dynamic> json) _fromJson;

  ListRepository(
    this._httpService,
    this._url,
    this._fromJson,
  );

  Future<List<DTO>> loadResources(RequestOptions<PARAMS> requestOptions,
      {CancelToken? cancelToken, bool cacheable = false}) async {
    final responses = await _httpService.getResources(
      _url,
      params: requestOptions.requestParameters,
      cancelToken: cancelToken,
      cacheable: cacheable,
    );
    return responses.map((response) => _fromJson(response)).toList();
  }

  Future<List<DTO>> searchResources(RequestOptions<PARAMS> requestOptions,
      {CancelToken? cancelToken, bool cacheable = false}) async {
    final responses = await _httpService.searchResources(
      '$_url/search',
      requestOptions,
      cancelToken: cancelToken,
      cacheable: cacheable,
    );
    return responses.map((response) => _fromJson(response)).toList();
  }
}
