import 'package:supabase_flutter/supabase_flutter.dart';

/// Base class for all authentication states.
abstract class AuthState {
  const AuthState();
}

/// Initial state before any authentication action.
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state during authentication operations.
class AuthLoading extends AuthState {
  const AuthLoading();
}

// ─────────────────────────────────────────────────────────────────────────────
// Signup States
// ─────────────────────────────────────────────────────────────────────────────

/// Signup was successful.
class AuthSignupSuccess extends AuthState {
  final User? user;
  final String? message;

  const AuthSignupSuccess({this.user, this.message});
}

/// Signup failed with an error.
class AuthSignupError extends AuthState {
  final String error;

  const AuthSignupError(this.error);
}

// ─────────────────────────────────────────────────────────────────────────────
// Login States
// ─────────────────────────────────────────────────────────────────────────────

/// Login was successful.
class AuthLoginSuccess extends AuthState {
  final User user;

  const AuthLoginSuccess(this.user);
}

/// Login failed with an error.
class AuthLoginError extends AuthState {
  final String error;

  const AuthLoginError(this.error);
}

// ─────────────────────────────────────────────────────────────────────────────
// Logout States
// ─────────────────────────────────────────────────────────────────────────────

/// Logout was successful.
class AuthLogoutSuccess extends AuthState {
  const AuthLogoutSuccess();
}

/// Logout failed with an error.
class AuthLogoutError extends AuthState {
  final String error;

  const AuthLogoutError(this.error);
}

// ─────────────────────────────────────────────────────────────────────────────
// Email OTP States
// ─────────────────────────────────────────────────────────────────────────────

/// OTP was sent to email successfully.
class AuthOtpSent extends AuthState {
  final String email;

  const AuthOtpSent(this.email);
}

/// Failed to send OTP.
class AuthOtpSendError extends AuthState {
  final String error;

  const AuthOtpSendError(this.error);
}

/// OTP verification was successful.
class AuthOtpVerified extends AuthState {
  final User? user;

  const AuthOtpVerified(this.user);
}

/// OTP verification failed.
class AuthOtpVerifyError extends AuthState {
  final String error;

  const AuthOtpVerifyError(this.error);
}

// ─────────────────────────────────────────────────────────────────────────────
// Password Reset States
// ─────────────────────────────────────────────────────────────────────────────

/// Password reset email was sent.
class AuthPasswordResetSent extends AuthState {
  final String email;

  const AuthPasswordResetSent(this.email);
}

/// Failed to send password reset email.
class AuthPasswordResetError extends AuthState {
  final String error;

  const AuthPasswordResetError(this.error);
}

/// Password was updated successfully.
class AuthPasswordUpdateSuccess extends AuthState {
  const AuthPasswordUpdateSuccess();
}

/// Failed to update password.
class AuthPasswordUpdateError extends AuthState {
  final String error;

  const AuthPasswordUpdateError(this.error);
}

// ─────────────────────────────────────────────────────────────────────────────
// Authenticated State
// ─────────────────────────────────────────────────────────────────────────────

/// User is authenticated.
class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated(this.user);
}

/// User is not authenticated.
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}
