import 'dart:io';
import 'package:campaign_manager/model/leave_request_model.dart';

import '../core/services/http_service.dart';

class LeaveRequestRepository {
  static final LeaveRequestRepository instance = LeaveRequestRepository._();

  factory LeaveRequestRepository() => instance;

  LeaveRequestRepository._();

  final _httpService = HttpService();

  Future<void> getLeaveRequestsByDate() async {
    try {
      final response = await _httpService.request(
        '/api/v1/leave-requests',
        method: HttpMethod.get,
      );

      if (response.success) {
        return response.data;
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

  Future<LeaveRequestModel> createLeaveRequest({
    required String employeeId,
    required String leaveType,
    required DateTime startDate,
    required DateTime endDate,
    required String reason,
    required String requestedSlot,
    File? supportingDocument,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'leaveType': leaveType.toLowerCase().trim(),
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'reason': reason,
        'requestedSlot': requestedSlot,
        // Add supporting document if provided
        if (supportingDocument != null)
          'supportingDocument': supportingDocument,
      };

      final response = await _httpService.request(
        '/api/v1/leave-requests',
        method: HttpMethod.multipart,
        multipartMethod: "POST",
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['leaveRequest'];
        return LeaveRequestModel.fromJson(data);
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
