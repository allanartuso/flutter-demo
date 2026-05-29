import 'package:flutter_application_1/shared/data-model/user-auth/change_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/confirmation_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/forgot_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/google_user_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/reset_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_context_model.dart';
import 'package:flutter_application_1/shared/data-access/rest/rest_service.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthRepository {
  final googleEndpoint = 'google-auth/sign';
  final endpoint = 'auth';
  final HttpService httpService;

  AuthRepository(this.httpService);

  Future<UserContext> getJwtTokenFromGoogleAccessToken(
      String accessToken) async {
    final googleUserAuth = GoogleUserAuth(accessToken: accessToken);
    final response = await httpService.post(googleEndpoint, googleUserAuth);

    return UserContext.fromJson(response);
  }

  Future<UserContext> signIn(UserAuth userAuth) async {
    final response = await httpService.post('$endpoint/signin', userAuth);

    return UserContext.fromJson(response);
  }

  Future<UserContext> signUp(UserAuth userAuth) async {
    final response = await httpService.post('$endpoint/signup', userAuth);

    return UserContext.fromJson(response);
  }

  Future<ConfirmationAuthModel> forgotPassword(
      ForgotPasswordAuthModel model) async {
    final response = await httpService.post('$endpoint/forgot-password', model);

    return ConfirmationAuthModel.fromJson(response);
  }

  Future<UserContext> resetPassword(ResetPasswordAuthModel model) async {
    final response = await httpService.put('$endpoint/reset-password', model);

    return UserContext.fromJson(response);
  }

  Future<UserContext> changePassword(ChangePasswordAuthModel model) async {
    final response = await httpService.put('$endpoint/change-password', model);

    return UserContext.fromJson(response);
  }
}
