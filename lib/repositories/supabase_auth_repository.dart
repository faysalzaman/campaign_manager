import 'package:supabase_flutter/supabase_flutter.dart';

/// Repository for Supabase authentication operations.
class SupabaseAuthRepository {
  static final SupabaseAuthRepository instance = SupabaseAuthRepository._();

  factory SupabaseAuthRepository() => instance;

  SupabaseAuthRepository._();

  final SupabaseClient _client = Supabase.instance.client;

  /// Sign up a new user with email and password.
  ///
  /// Returns [AuthResponse] on success.
  /// Throws [AuthException] on failure.
  /// Note: Phone number is stored in user metadata, not as primary auth method.
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    String? phone,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      // Merge phone into metadata if provided (Supabase doesn't allow both email and phone for signup)
      final userData = <String, dynamic>{
        ...?metadata,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      };

      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: userData.isNotEmpty ? userData : null,
      );

      if (response.user == null) {
        throw const AuthException('Signup failed. Please try again.');
      }

      return response;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Sign in with email and password.
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return response;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Sign in with phone and password.
  Future<AuthResponse> signInWithPhone({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        phone: phone,
        password: password,
      );

      return response;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Send OTP to email for verification.
  Future<void> sendEmailOtp(String email) async {
    try {
      await _client.auth.signInWithOtp(email: email);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Verify OTP sent to email.
  Future<AuthResponse> verifyEmailOtp({
    required String email,
    required String token,
  }) async {
    try {
      final response = await _client.auth.verifyOTP(
        email: email,
        token: token,
        type: OtpType.email,
      );

      return response;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Sign out the current user.
  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Get the current user.
  User? get currentUser => _client.auth.currentUser;

  /// Get the current session.
  Session? get currentSession => _client.auth.currentSession;

  /// Check if user is authenticated.
  bool get isAuthenticated => currentUser != null;

  /// Listen to auth state changes.
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  /// Reset password for email.
  Future<void> resetPasswordForEmail(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Update user password.
  Future<UserResponse> updatePassword(String newPassword) async {
    try {
      final response = await _client.auth.updateUser(
        UserAttributes(password: newPassword),
      );

      return response;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException(e.toString());
    }
  }
}
