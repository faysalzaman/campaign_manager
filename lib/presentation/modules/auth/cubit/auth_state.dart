class AuthState {}

class AuthInitialState extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoginSuccessState extends AuthState {}

class AuthLoginErrorState extends AuthState {
  final String error;

  AuthLoginErrorState(this.error);
}

class AuthSignupSuccessState extends AuthState {}

class AuthSignupErrorState extends AuthState {
  final String error;

  AuthSignupErrorState(this.error);
}

class AuthProfileUpdateSuccessState extends AuthState {}

class AuthProfileUpdateErrorState extends AuthState {
  final String error;

  AuthProfileUpdateErrorState(this.error);
}

class AuthLogoutLoadingState extends AuthState {}

class AuthLogoutLoadedState extends AuthState {}

class AuthLogoutErrorState extends AuthState {
  final String error;

  AuthLogoutErrorState(this.error);
}

// NFC Login States
class AuthNfcLoginSuccessState extends AuthState {}

class AuthNfcLoginErrorState extends AuthState {
  final String error;

  AuthNfcLoginErrorState(this.error);
}

// NFC Enable States
class AuthNfcEnableLoadingState extends AuthState {}

class AuthNfcEnableSuccessState extends AuthState {}

class AuthNfcEnableErrorState extends AuthState {
  final String error;

  AuthNfcEnableErrorState(this.error);
}

// NFC Disable States
class AuthNfcDisableLoadingState extends AuthState {}

class AuthNfcDisableSuccessState extends AuthState {}

class AuthNfcDisableErrorState extends AuthState {
  final String error;

  AuthNfcDisableErrorState(this.error);
}

// Forgot Password States
class AuthForgotPasswordLoadingState extends AuthState {}

class AuthForgotPasswordSuccessState extends AuthState {
  final String message;

  AuthForgotPasswordSuccessState(this.message);
}

class AuthForgotPasswordErrorState extends AuthState {
  final String error;

  AuthForgotPasswordErrorState(this.error);
}

// Reset Password States
class AuthResetPasswordLoadingState extends AuthState {}

class AuthResetPasswordSuccessState extends AuthState {
  final String message;

  AuthResetPasswordSuccessState(this.message);
}

class AuthResetPasswordErrorState extends AuthState {
  final String error;

  AuthResetPasswordErrorState(this.error);
}
