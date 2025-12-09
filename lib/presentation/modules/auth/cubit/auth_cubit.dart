import 'package:campaign_manager/presentation/modules/auth/cubit/auth_state.dart';
import 'package:campaign_manager/repositories/supabase_auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

/// Cubit for managing Supabase authentication state.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  final SupabaseAuthRepository _authRepository = SupabaseAuthRepository();

  /// Get AuthCubit from context.
  static AuthCubit get(context) => BlocProvider.of(context);

  /// Current authenticated user.
  User? get currentUser => _authRepository.currentUser;

  /// Check if user is authenticated.
  bool get isAuthenticated => _authRepository.isAuthenticated;

  // ─────────────────────────────────────────────────────────────────────────────
  // Signup
  // ─────────────────────────────────────────────────────────────────────────────

  /// Sign up with email and password.
  ///
  /// [email] - User's email address.
  /// [password] - User's password.
  /// [phone] - Optional phone number.
  /// [metadata] - Optional user metadata (e.g., name, etc.).
  Future<void> signUp({
    required String email,
    required String password,
    String? phone,
    Map<String, dynamic>? metadata,
  }) async {
    emit(const AuthLoading());

    try {
      final response = await _authRepository.signUp(
        email: email,
        password: password,
        phone: phone,
        metadata: metadata,
      );

      // Check if email confirmation is required
      if (response.user?.emailConfirmedAt == null) {
        emit(
          AuthSignupSuccess(
            user: response.user,
            message: 'Please check your email to verify your account.',
          ),
        );
      } else {
        emit(AuthSignupSuccess(user: response.user));
      }
    } catch (e) {
      print('Signup Error: $e');
      emit(AuthSignupError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Login
  // ─────────────────────────────────────────────────────────────────────────────

  /// Sign in with email and password.
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());

    try {
      final response = await _authRepository.signInWithEmail(
        email: email,
        password: password,
      );

      if (response.user != null) {
        emit(AuthLoginSuccess(response.user!));
      } else {
        emit(const AuthLoginError('Login failed. Please try again.'));
      }
    } catch (e) {
      print('Login Error: $e');
      emit(AuthLoginError(e.toString()));
    }
  }

  /// Sign in with phone and password.
  Future<void> signInWithPhone({
    required String phone,
    required String password,
  }) async {
    emit(const AuthLoading());

    try {
      final response = await _authRepository.signInWithPhone(
        phone: phone,
        password: password,
      );

      if (response.user != null) {
        emit(AuthLoginSuccess(response.user!));
      } else {
        emit(const AuthLoginError('Login failed. Please try again.'));
      }
    } on AuthException catch (e) {
      emit(AuthLoginError(e.message));
    } catch (e) {
      emit(AuthLoginError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Logout
  // ─────────────────────────────────────────────────────────────────────────────

  /// Sign out the current user.
  Future<void> signOut() async {
    emit(const AuthLoading());

    try {
      await _authRepository.signOut();
      emit(const AuthLogoutSuccess());
    } on AuthException catch (e) {
      emit(AuthLogoutError(e.message));
    } catch (e) {
      emit(AuthLogoutError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Email OTP
  // ─────────────────────────────────────────────────────────────────────────────

  /// Send OTP to email for verification.
  Future<void> sendEmailOtp(String email) async {
    emit(const AuthLoading());

    try {
      await _authRepository.sendEmailOtp(email);
      emit(AuthOtpSent(email));
    } on AuthException catch (e) {
      emit(AuthOtpSendError(e.message));
    } catch (e) {
      emit(AuthOtpSendError(e.toString()));
    }
  }

  /// Verify OTP sent to email.
  Future<void> verifyEmailOtp({
    required String email,
    required String token,
  }) async {
    emit(const AuthLoading());

    try {
      final response = await _authRepository.verifyEmailOtp(
        email: email,
        token: token,
      );

      emit(AuthOtpVerified(response.user));
    } on AuthException catch (e) {
      emit(AuthOtpVerifyError(e.message));
    } catch (e) {
      emit(AuthOtpVerifyError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Password Reset
  // ─────────────────────────────────────────────────────────────────────────────

  /// Send password reset email.
  Future<void> resetPasswordForEmail(String email) async {
    emit(const AuthLoading());

    try {
      await _authRepository.resetPasswordForEmail(email);
      emit(AuthPasswordResetSent(email));
    } on AuthException catch (e) {
      emit(AuthPasswordResetError(e.message));
    } catch (e) {
      emit(AuthPasswordResetError(e.toString()));
    }
  }

  /// Update user password.
  Future<void> updatePassword(String newPassword) async {
    emit(const AuthLoading());

    try {
      await _authRepository.updatePassword(newPassword);
      emit(const AuthPasswordUpdateSuccess());
    } on AuthException catch (e) {
      emit(AuthPasswordUpdateError(e.message));
    } catch (e) {
      emit(AuthPasswordUpdateError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Auth State Management
  // ─────────────────────────────────────────────────────────────────────────────

  /// Check and restore authentication state.
  void checkAuthStatus() {
    final user = _authRepository.currentUser;
    if (user != null) {
      emit(AuthAuthenticated(user));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  /// Reset to initial state.
  void reset() {
    emit(const AuthInitial());
  }
}
