import 'package:flutter_application_1/shared/data-access/auth/state/auth_effects.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/change_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/forgot_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/reset_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_context_model.dart';
import 'package:flutter_application_1/shared/data-access/rest/secure_device_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthFacade {
  final AuthEffects authEffects;
  final SecureDeviceStorage secureDeviceStorage;

  AuthFacade(this.authEffects, this.secureDeviceStorage);

  Future<void> init() {
    return authEffects.init();
  }

  UserContext? selectResource() {
    return authEffects.state.resource.value;
  }

  bool selectIsLoading() {
    return authEffects.state.isLoading.value;
  }

  String selectError() {
    return authEffects.state.error.value;
  }

  bool isReady() {
    return authEffects.state.isLoading.value == false &&
        authEffects.state.resource.value != null;
  }

  bool selectIsResetPassword() {
    return authEffects.state.isResetPassword.value;
  }

  void googleSignIn() {
    authEffects.googleSignIn();
  }

  void signIn(UserAuth userAuth) {
    authEffects.signIn(userAuth);
  }

  Future<void> signUp(UserAuth userAuth) {
    return authEffects.signUp(userAuth);
  }

  void signOut() {
    authEffects.signOut();
  }

  void forgotPassword(ForgotPasswordAuthModel model) {
    authEffects.forgotPassword(model);
  }

  void resetPassword(ResetPasswordAuthModel model) {
    authEffects.resetPassword(model);
  }

  void changePassword(ChangePasswordAuthModel model) {
    authEffects.changePassword(model);
  }
}
