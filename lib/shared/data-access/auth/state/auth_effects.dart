import 'package:flutter_application_1/shared/data-access/auth/auth_repository.dart';
import 'package:flutter_application_1/shared/data-access/auth/google_auth.dart';
import 'package:flutter_application_1/shared/data-access/auth/state/auth_state.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/change_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/forgot_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/reset_password_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_auth_model.dart';
import 'package:flutter_application_1/shared/data-model/user-auth/user_context_model.dart';
import 'package:flutter_application_1/shared/data-access/rest/secure_device_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:signals/signals.dart';
import 'dart:convert';

@singleton
class AuthEffects {
  final GoogleAuth googleAuth;
  final AuthRepository authRepository;
  final AuthState state = AuthState();
  final SecureDeviceStorage secureDeviceStorage;

  AuthEffects(this.googleAuth, this.authRepository, this.secureDeviceStorage);

  Future<void> init() async {
    state.isLoading.value = true;

    try {
      final userContextJson = await secureDeviceStorage.get('userContext');

      batch(() {
        state.error.value = '';
        state.googleSignInAccount.value = null;
        state.resource.value = userContextJson != null
            ? UserContext.fromJson(jsonDecode(userContextJson))
            : null;
        state.isLoading.value = false;
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.googleSignInAccount.value = null;
        _removeContext();
      });
    }
  }

  Future<void> signUp(UserAuth userAuth) async {
    state.isLoading.value = true;
    try {
      final userContext = await authRepository.signUp(userAuth);

      batch(() {
        state.error.value = '';
        state.googleSignInAccount.value = null;
        _setContext(userContext);
        state.isLoading.value = false;
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.googleSignInAccount.value = null;
        _removeContext();
      });
    }
  }

  void signIn(UserAuth userAuth) async {
    state.isLoading.value = true;
    try {
      final userContext = await authRepository.signIn(userAuth);

      batch(() {
        state.error.value = '';
        state.googleSignInAccount.value = null;
        _setContext(userContext);
        state.isLoading.value = false;
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.googleSignInAccount.value = null;
        _removeContext();
      });
    }
  }

  void googleSignIn() async {
    state.isLoading.value = true;
    try {
      final googleSignInAccount = await googleAuth.signIn();
      final authentication = await googleSignInAccount?.authentication;
      final accessToken = authentication?.accessToken;
      if (accessToken == null) {
        throw Exception('accessToken is null');
      }

      final userContext =
          await authRepository.getJwtTokenFromGoogleAccessToken(accessToken);

      batch(() {
        state.googleSignInAccount.value = googleSignInAccount;
        _setContext(userContext);
        state.isLoading.value = false;
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.googleSignInAccount.value = null;
        _removeContext();
      });
    }
  }

  void signOut() async {
    state.isLoading.value = true;

    try {
      if (state.googleSignInAccount.value != null) {
        await googleAuth.signOut();
      }

      batch(() {
        state.googleSignInAccount.value = null;
        _removeContext();
        state.isLoading.value = false;
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
      });
    }
  }

  void forgotPassword(ForgotPasswordAuthModel model) async {
    state.isLoading.value = true;
    try {
      await authRepository.forgotPassword(model);
      batch(() {
        state.isResetPassword.value = true;
        state.isLoading.value = false;
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.isLoading.value = false;
        state.error.value = error.toString();
      });
    }
  }

  void resetPassword(ResetPasswordAuthModel model) async {
    state.isLoading.value = true;
    try {
      final userContext = await authRepository.resetPassword(model);
      batch(() {
        state.isResetPassword.value = false;
        state.isLoading.value = false;
        _setContext(userContext);
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        _removeContext();
      });
    }
  }

  void changePassword(ChangePasswordAuthModel model) async {
    state.isLoading.value = true;
    try {
      final userContext = await authRepository.changePassword(model);
      batch(() {
        state.isLoading.value = false;
        _setContext(userContext);
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
      });
    }
  }

  void _setContext(UserContext userContext) {
    secureDeviceStorage.set('userContext', jsonEncode(userContext));
    state.resource.value = userContext;
  }

  void _removeContext() {
    secureDeviceStorage.remove('userContext');
    state.resource.value = null;
  }
}
