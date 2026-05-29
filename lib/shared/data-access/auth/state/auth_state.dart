import 'package:flutter_application_1/shared/data-model/user-auth/user_context_model.dart';
import 'package:flutter_application_1/shared/utils/store/form/models/form_state.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:signals/signals.dart';

final class AuthState extends FormState<UserContext> {
  final Signal<GoogleSignInAccount?> googleSignInAccount;
  final Signal<bool> isResetPassword;

  AuthState()
      : googleSignInAccount = Signal(null),
        isResetPassword = Signal(false),
        super();
}
