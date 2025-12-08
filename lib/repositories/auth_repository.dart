import 'dart:io';
import 'package:campaign_manager/model/login_model.dart';

import '../core/services/http_service.dart';

class AuthRepository {
  static final AuthRepository instance = AuthRepository._();

  factory AuthRepository() => instance;

  AuthRepository._();

  final _httpService = HttpService();

  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await _httpService.request(
        '/api/v1/employees/login',
        method: HttpMethod.post,
        payload: {'email': email, 'password': password},
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow; // Re-throw to preserve the original error message
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  Future<LoginResponse> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
    required String employeeId,
    required String iqamaNumber,
    File? imageFile,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'email': email.trim(),
        'password': password,
        'phone': phone.trim(),
        'employeeId': employeeId.trim(),
        'iqamaNumber': iqamaNumber.trim(),
        // Add image file if provided
        if (imageFile != null) 'imageUrl': imageFile,
      };

      final response = await _httpService.request(
        '/api/v1/employees',
        method: HttpMethod.multipart,
        multipartMethod: "POST",
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // update profile method
  Future<LoginResponse> updateProfile({
    required String employeeId,
    String? firstName,
    String? lastName,
    String? phone,
    File? imageFile,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        if (firstName != null && firstName.isNotEmpty)
          'firstName': firstName.trim(),
        if (lastName != null && lastName.isNotEmpty)
          'lastName': lastName.trim(),
        if (phone != null && phone.isNotEmpty) 'phone': phone.trim(),
        // Add image file if provided
        if (imageFile != null) 'imageUrl': imageFile,
      };

      final response = await _httpService.request(
        '/api/v1/employees/$employeeId',
        method: HttpMethod.multipart,
        multipartMethod: "PUT",
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // NFC Login
  Future<LoginResponse> nfcLogin(String nfcTagId) async {
    try {
      final response = await _httpService.request(
        '/api/v1/employees/nfc/login',
        method: HttpMethod.post,
        payload: {'nfcTagId': nfcTagId},
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // Enable NFC for Employee
  Future<LoginResponse> enableNfc({
    required String employeeId,
    required String nfcTagId,
  }) async {
    try {
      final response = await _httpService.request(
        '/api/v1/employees/$employeeId/nfc/enable',
        method: HttpMethod.patch,
        payload: {'nfcTagId': nfcTagId},
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // Disable NFC for Employee
  Future<LoginResponse> disableNfc({required String employeeId}) async {
    try {
      final response = await _httpService.request(
        '/api/v1/employees/$employeeId/nfc/disable',
        method: HttpMethod.patch,
      );

      if (response.success) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // Forgot Password - Send OTP
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await _httpService.request(
        '/api/v1/admins/forgot-password',
        method: HttpMethod.post,
        payload: {'email': email},
      );

      if (response.success) {
        return response.data ?? {'message': response.message};
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }

  // Reset Password with OTP
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await _httpService.request(
        '/api/v1/admins/reset-password',
        method: HttpMethod.post,
        payload: {
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        },
      );

      if (response.success) {
        return response.data ?? {'message': response.message};
      } else {
        throw HttpException(
          message: response.message,
          statusCode: response.statusCode,
          response: response.data,
        );
      }
    } on HttpException {
      rethrow;
    } catch (e) {
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
      );
    }
  }
}
