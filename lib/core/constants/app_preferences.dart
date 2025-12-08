import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../model/login_model.dart';

class AppPreferences {
  // Private constructor to prevent instantiation
  AppPreferences._();

  // Storage keys
  static const String _keyAccessToken = 'access_token';
  static const String _keyUserData = 'user_data';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserFirstName = 'user_first_name';
  static const String _keyUserLastName = 'user_last_name';
  static const String _keyUserPhone = 'user_phone';
  static const String _keyUserExtensions = 'user_extensions';
  static const String _keyUserStatus = 'user_status';
  static const String _keyUserPosition = 'user_position';
  static const String _keyUserDepartment = 'user_department';
  static const String _keyUserDesignation = 'user_designation';
  static const String _keyUserEmployeeType = 'user_employee_type';
  static const String _keyUserEmployeeId = 'user_employee_id';
  static const String _keyUserImageUrl = 'user_image_url';
  static const String _keyUserIsNfcEnabled = 'user_is_nfc_enabled';
  static const String _keyUserNfcTagId = 'user_nfc_tag_id';
  static const String _keyUserIqamaNumber = 'user_iqama_number';
  static const String _keyUserPriority = 'user_priority';
  static const String _keyUserBio = 'user_bio';
  static const String _keyUserLocation = 'user_location';
  static const String _keyUserHiredAt = 'user_hired_at';
  static const String _keyUserEducation = 'user_education';
  static const String _keyUserCertifications = 'user_certifications';
  static const String _keyUserSpecializations = 'user_specializations';
  static const String _keyUserDepartmentId = 'user_department_id';
  static const String _keyRememberMe = 'remember_me';

  // this is for singleton access
  static get instance => AppPreferences._();

  // Access Token methods
  static Future<void> setAccessToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyAccessToken, token);
  }

  static Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAccessToken);
  }

  static Future<void> removeAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyAccessToken);
  }

  // User data methods - Save entire user object
  static Future<void> saveEmployee(Employee employee) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserData, jsonEncode(employee.toJson()));

    // Also save individual fields for easier access
    await prefs.setString(_keyUserId, employee.id ?? '');
    await prefs.setString(_keyUserEmail, employee.email ?? '');
    await prefs.setString(_keyUserFirstName, employee.firstName ?? '');
    await prefs.setString(_keyUserLastName, employee.lastName ?? '');
    await prefs.setString(_keyUserPhone, employee.phone ?? '');
    await prefs.setString(_keyUserExtensions, employee.extensions ?? '');
    await prefs.setString(_keyUserStatus, employee.status ?? '');
    await prefs.setString(_keyUserPosition, employee.position ?? '');
    await prefs.setString(_keyUserDepartment, employee.department ?? '');
    await prefs.setString(_keyUserDesignation, employee.designation ?? '');
    await prefs.setString(_keyUserEmployeeType, employee.employeeType ?? '');
    await prefs.setString(_keyUserEmployeeId, employee.employeeId ?? '');
    await prefs.setString(_keyUserImageUrl, employee.imageUrl ?? '');
    await prefs.setBool(_keyUserIsNfcEnabled, employee.isNfcEnabled ?? false);
    await prefs.setString(_keyUserNfcTagId, employee.nfcTagId ?? '');
    await prefs.setString(_keyUserIqamaNumber, employee.iqamaNumber ?? '');
    await prefs.setString(_keyUserPriority, employee.priority ?? '');
    await prefs.setString(_keyUserBio, employee.bio ?? '');
    await prefs.setString(_keyUserLocation, employee.location ?? '');
    await prefs.setString(_keyUserHiredAt, employee.hiredAt ?? '');
    await prefs.setString(_keyUserEducation, employee.education ?? '');
    await prefs.setString(
      _keyUserCertifications,
      employee.certifications ?? '',
    );
    await prefs.setString(
      _keyUserSpecializations,
      employee.specializations ?? '',
    );
    await prefs.setString(_keyUserDepartmentId, employee.departmentId ?? '');
  }

  // Save login response (token and employee data)
  static Future<void> saveLoginResponse(LoginResponse loginResponse) async {
    if (loginResponse.data?.token != null) {
      await setAccessToken(loginResponse.data!.token!);
    }
    if (loginResponse.data?.employee != null) {
      await saveEmployee(loginResponse.data!.employee!);
    }
  }

  // Get the entire employee object
  static Future<Employee?> getEmployee() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_keyUserData);
    if (userJson == null) return null;

    try {
      return Employee.fromJson(jsonDecode(userJson));
    } catch (e) {
      return null;
    }
  }

  // Individual getters for employee fields
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserId);
  }

  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail);
  }

  static Future<String?> getUserFirstName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserFirstName);
  }

  static Future<String?> getUserLastName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserLastName);
  }

  static Future<String?> getUserFullName() async {
    final firstName = await getUserFirstName();
    final lastName = await getUserLastName();
    return '${firstName ?? ''} ${lastName ?? ''}'.trim();
  }

  static Future<String?> getUserPhone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserPhone);
  }

  static Future<String?> getUserExtensions() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserExtensions);
  }

  static Future<String?> getUserStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserStatus);
  }

  static Future<bool> getUserIsActive() async {
    final status = await getUserStatus();
    return status?.toLowerCase() == 'active';
  }

  static Future<String?> getUserPosition() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserPosition);
  }

  static Future<String?> getUserDepartment() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserDepartment);
  }

  static Future<String?> getUserDesignation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserDesignation);
  }

  static Future<String?> getUserEmployeeType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmployeeType);
  }

  static Future<String?> getUserEmployeeId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmployeeId);
  }

  static Future<String?> getUserImageUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserImageUrl);
  }

  static Future<bool> getUserIsNfcEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyUserIsNfcEnabled) ?? false;
  }

  static Future<String?> getUserNfcTagId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserNfcTagId);
  }

  static Future<String?> getUserIqamaNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserIqamaNumber);
  }

  static Future<String?> getUserPriority() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserPriority);
  }

  static Future<String?> getUserBio() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserBio);
  }

  static Future<String?> getUserLocation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserLocation);
  }

  static Future<String?> getUserHiredAt() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserHiredAt);
  }

  static Future<String?> getUserEducation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEducation);
  }

  static Future<String?> getUserCertifications() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserCertifications);
  }

  static Future<String?> getUserSpecializations() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserSpecializations);
  }

  static Future<String?> getUserDepartmentId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserDepartmentId);
  }

  // Update individual employee fields
  static Future<void> setUserStatus(String status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserStatus, status);
  }

  static Future<void> setUserPosition(String position) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserPosition, position);
  }

  static Future<void> setUserDepartment(String department) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserDepartment, department);
  }

  static Future<void> setUserDesignation(String designation) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserDesignation, designation);
  }

  static Future<void> setUserImageUrl(String imageUrl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserImageUrl, imageUrl);
  }

  static Future<void> setUserIsNfcEnabled(bool isEnabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyUserIsNfcEnabled, isEnabled);
  }

  static Future<void> setUserNfcTagId(String nfcTagId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserNfcTagId, nfcTagId);
  }

  static Future<void> setUserIqamaNumber(String iqamaNumber) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserIqamaNumber, iqamaNumber);
  }

  static Future<void> setUserExtensions(String extensions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserExtensions, extensions);
  }

  static Future<void> setUserPriority(String priority) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserPriority, priority);
  }

  static Future<void> setUserBio(String bio) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserBio, bio);
  }

  static Future<void> setUserLocation(String location) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserLocation, location);
  }

  static Future<void> setUserEducation(String education) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserEducation, education);
  }

  static Future<void> setUserCertifications(String certifications) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserCertifications, certifications);
  }

  static Future<void> setUserSpecializations(String specializations) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserSpecializations, specializations);
  }

  // Clear user data
  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserData);
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserFirstName);
    await prefs.remove(_keyUserLastName);
    await prefs.remove(_keyUserPhone);
    await prefs.remove(_keyUserExtensions);
    await prefs.remove(_keyUserStatus);
    await prefs.remove(_keyUserPosition);
    await prefs.remove(_keyUserDepartment);
    await prefs.remove(_keyUserDesignation);
    await prefs.remove(_keyUserEmployeeType);
    await prefs.remove(_keyUserEmployeeId);
    await prefs.remove(_keyUserImageUrl);
    await prefs.remove(_keyUserIsNfcEnabled);
    await prefs.remove(_keyUserNfcTagId);
    await prefs.remove(_keyUserIqamaNumber);
    await prefs.remove(_keyUserPriority);
    await prefs.remove(_keyUserBio);
    await prefs.remove(_keyUserLocation);
    await prefs.remove(_keyUserHiredAt);
    await prefs.remove(_keyUserEducation);
    await prefs.remove(_keyUserCertifications);
    await prefs.remove(_keyUserSpecializations);
    await prefs.remove(_keyUserDepartmentId);
  }

  // Remember Me methods
  static Future<void> setRememberMe(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyRememberMe, value);
  }

  static Future<bool> getRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyRememberMe) ?? false;
  }

  // Helper to clear all data (for logout)
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyAccessToken);
    await prefs.remove(_keyRememberMe);
    await clearUserData();
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // Backward compatibility aliases
  @Deprecated('Use getEmployee() instead')
  static Future<Employee?> getUser() async {
    return await getEmployee();
  }

  @Deprecated('Use saveEmployee() instead')
  static Future<void> saveUser(Employee employee) async {
    await saveEmployee(employee);
  }

  @Deprecated('Use getUserFirstName() instead')
  static Future<String?> getUserName() async {
    return await getUserFullName();
  }
}
