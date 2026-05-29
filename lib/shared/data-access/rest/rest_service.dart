import 'dart:io';
import 'package:dio/io.dart';
import 'package:flutter_application_1/shared/data-access/rest/cache_manager.dart';
import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/utils/config/app_config.dart';
import 'dart:async';
import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:mime/mime.dart';

final dio = Dio(BaseOptions(validateStatus: (int? status) {
  return status != null && status >= 200 && status < 300 || status == 304;
}));
final cacheManager = CacheManager();

@singleton
class HttpService {
  IConfig config;
  final Map<String, String> defaultHeaders = {
    Headers.contentTypeHeader: 'application/json'
  };

  HttpService(this.config);

  String getUrl(String endpoint) {
    return '${config.baseUrl}/$endpoint';
  }

  Options _getOptions({
    Map<String, String>? headers,
    bool cacheable = false,
  }) {
    return Options(
      headers: headers ?? defaultHeaders,
      extra: {'cache': cacheable},
    );
  }

  void initHttpClient(List<Interceptor> interceptors, bool trustSelfSigned) {
    for (final interceptor in interceptors) {
      dio.interceptors.add(interceptor);
    }
    cacheManager.attachToDio(dio);

    if (trustSelfSigned) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, host, port) => trustSelfSigned;
        return client;
      };
    }
  }

  Future<Map<String, dynamic>> getResource(
    String url, {
    Map<String, String>? headers,
    bool cacheable = false,
  }) async {
    final response = await dio.get(
      getUrl(url),
      options: _getOptions(cacheable: cacheable, headers: headers),
    );

    return response.data;
  }

  Future<List<dynamic>> getResources(
    String url, {
    Dto? params,
    Map<String, String>? headers,
    CancelToken? cancelToken,
    bool cacheable = false,
  }) async {
    final response = await dio.get(
      getUrl(url),
      options: _getOptions(cacheable: cacheable, headers: headers),
      queryParameters: params?.toJson(),
      cancelToken: cancelToken,
    );

    return response.data;
  }

  Future<List<dynamic>> searchResources<T extends Dto>(
    String url,
    T? body, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
    bool cacheable = false,
  }) async {
    final response = await dio.post(
      getUrl(url),
      data: body != null ? jsonEncode(body.toJson()) : null,
      options: _getOptions(cacheable: cacheable, headers: headers),
      cancelToken: cancelToken,
    );

    return response.data;
  }

  Future<Map<String, dynamic>> put<T extends Dto>(String url, T body,
      {Map<String, String>? headers}) async {
    final response = await dio.put(
      getUrl(url),
      data: jsonEncode(body.toJson()),
      options: Options(headers: headers ?? defaultHeaders),
    );

    if (response.statusCode != 200) {
      throw Exception(response.data);
    }

    return response.data;
  }

  Future<Map<String, dynamic>> post<T extends Dto>(String url, T? body,
      {Map<String, String>? headers}) async {
    final response = await dio.post(
      getUrl(url),
      data: body != null ? jsonEncode(body.toJson()) : null,
      options: Options(headers: headers ?? defaultHeaders),
    );

    return response.data;
  }

  Future<void> delete(String url, {Map<String, String>? headers}) async {
    await dio.delete(
      getUrl(url),
      options: Options(headers: headers ?? defaultHeaders),
    );
    return;
  }

  Future<Map<String, dynamic>> postImage<T extends Dto>(String url, File? file,
      {Map<String, String>? headers}) async {
    final filename = file?.path.split('/').last;

    final formData = FormData.fromMap({
      'avatars': file != null && filename != null
          ? [
              MultipartFile.fromBytes(
                await file.readAsBytes(),
                filename: filename,
                contentType: DioMediaType.parse(lookupMimeType(filename)!),
              )
            ]
          : [],
    });

    final response = await dio.post(
      getUrl(url),
      data: formData,
      options: Options(headers: headers ?? defaultHeaders),
    );

    return response.data;
  }
}
