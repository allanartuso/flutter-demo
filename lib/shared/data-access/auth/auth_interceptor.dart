import 'package:dio/dio.dart';
import 'package:flutter_application_1/shared/data-access/auth/auth_facade.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthInterceptor extends Interceptor {
  final AuthFacade authFacade;

  AuthInterceptor(this.authFacade);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = authFacade.selectResource()?.accessToken;

    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    super.onRequest(options, handler);
  }
}
