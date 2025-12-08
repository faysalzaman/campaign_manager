import 'dart:io';
import 'package:campaign_manager/core/constants/app_preferences.dart';
import 'package:campaign_manager/core/utils/error_handler.dart';
import 'package:campaign_manager/model/login_model.dart';
import 'package:campaign_manager/presentation/modules/auth/cubit/auth_state.dart';
import 'package:campaign_manager/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  final AuthRepository _authRepository = AuthRepository();
  Employee? user;

  static AuthCubit get(context) => BlocProvider.of(context);

  // login method
  void login(String email, String password) async {
    emit(AuthLoading());

    try {
      LoginResponse loginResponse = await _authRepository.login(
        email,
        password,
      );

      user = loginResponse.data?.employee;

      await AppPreferences.saveLoginResponse(loginResponse);
      emit(AuthLoginSuccessState());
    } catch (e) {
      emit(AuthLoginErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // signup method
  void signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
    required String employeeId,
    required String iqamaNumber,
    File? imageFile,
  }) async {
    emit(AuthLoading());

    try {
      await _authRepository.signup(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        phone: phone,
        employeeId: employeeId,
        iqamaNumber: iqamaNumber,
        imageFile: imageFile,
      );

      emit(AuthSignupSuccessState());
    } catch (e) {
      emit(AuthSignupErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // update profile method
  void updateProfile({
    required String employeeId,
    String? firstName,
    String? lastName,
    String? phone,
    File? imageFile,
  }) async {
    emit(AuthLoading());

    try {
      LoginResponse loginResponse = await _authRepository.updateProfile(
        employeeId: employeeId,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        imageFile: imageFile,
      );

      user = loginResponse.data?.employee;

      await AppPreferences.saveLoginResponse(loginResponse);

      emit(AuthProfileUpdateSuccessState());
    } catch (e) {
      emit(AuthProfileUpdateErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // logout
  void logout() async {
    emit(AuthLogoutLoadingState());

    try {
      // Clear all stored data
      await AppPreferences.clearAllData();

      // Reset cubit state
      user = null;

      emit(AuthLogoutLoadedState());
    } catch (e) {
      emit(AuthLogoutErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> restoreAuthState() async {
    try {
      final accessToken = await AppPreferences.getAccessToken();
      final savedEmployee = await AppPreferences.getEmployee();

      if (accessToken != null && savedEmployee != null) {
        user = savedEmployee;
        print('✅ Auth state restored for user: ${savedEmployee.firstName}');
        emit(AuthLoginSuccessState());
      } else {
        print('❌ No valid auth state to restore');
        emit(AuthInitialState());
      }
    } catch (e) {
      print('❌ Error restoring auth state: $e');
      emit(AuthInitialState());
    }
  }

  // NFC Login method
  void nfcLogin(String nfcTagId) async {
    emit(AuthLoading());

    try {
      LoginResponse loginResponse = await _authRepository.nfcLogin(nfcTagId);

      user = loginResponse.data?.employee;

      await AppPreferences.saveLoginResponse(loginResponse);
      emit(AuthNfcLoginSuccessState());
    } catch (e) {
      emit(AuthNfcLoginErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // Enable NFC method
  void enableNfc({required String employeeId, required String nfcTagId}) async {
    emit(AuthNfcEnableLoadingState());

    try {
      LoginResponse loginResponse = await _authRepository.enableNfc(
        employeeId: employeeId,
        nfcTagId: nfcTagId,
      );

      user = loginResponse.data?.employee;

      await AppPreferences.saveLoginResponse(loginResponse);
      emit(AuthNfcEnableSuccessState());
    } catch (e) {
      emit(AuthNfcEnableErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // Disable NFC method
  void disableNfc({required String employeeId}) async {
    emit(AuthNfcDisableLoadingState());

    try {
      LoginResponse loginResponse = await _authRepository.disableNfc(
        employeeId: employeeId,
      );

      user = loginResponse.data?.employee;

      await AppPreferences.saveLoginResponse(loginResponse);
      emit(AuthNfcDisableSuccessState());
    } catch (e) {
      emit(AuthNfcDisableErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // Forgot Password method
  void forgotPassword(String email) async {
    emit(AuthForgotPasswordLoadingState());

    try {
      final response = await _authRepository.forgotPassword(email);
      final message = response['message'] ?? 'OTP sent to your email';
      emit(AuthForgotPasswordSuccessState(message));
    } catch (e) {
      emit(AuthForgotPasswordErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }

  // Reset Password method
  void resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String confirmPassword,
  }) async {
    emit(AuthResetPasswordLoadingState());

    try {
      final response = await _authRepository.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );
      final message = response['message'] ?? 'Password reset successful';
      emit(AuthResetPasswordSuccessState(message));
    } catch (e) {
      emit(AuthResetPasswordErrorState(ErrorHandler.getErrorMessage(e)));
    }
  }
}
