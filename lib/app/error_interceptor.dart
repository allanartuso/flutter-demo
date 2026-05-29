import 'package:flutter_application_1/shared/data-access/auth/auth_facade.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';

@singleton
class ErrorInterceptor extends Interceptor {
  AuthFacade authFacade;

  ErrorInterceptor(this.authFacade);

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    if (err.response?.statusCode == 401) {
      authFacade.signOut();
    }

    if (CancelToken.isCancel(err)) {
      print("Handler Request was cancelled.");
      return;
    }

    print(err.response?.data);
    throw err.response?.data;
  }
}
