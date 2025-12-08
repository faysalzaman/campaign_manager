import 'package:campaign_manager/model/shift_change_request.model.dart';

import '../core/services/http_service.dart';

class ShiftChangeRepository {
  static final ShiftChangeRepository instance = ShiftChangeRepository._();

  factory ShiftChangeRepository() => instance;

  ShiftChangeRepository._();

  final _httpService = HttpService();

  // Get all shift change requests
  Future<List<ShiftChangeRequestModel>> getAllShiftChangeRequests() async {
    try {
      final response = await _httpService.request(
        '/api/v1/shift-change-requests',
        method: HttpMethod.get,
      );

      if (response.success) {
        final data = response.data['data']['shiftChangeRequests'] as List;
        return data.map((e) => ShiftChangeRequestModel.fromJson(e)).toList();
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
        response: null,
      );
    }
  }

  // Get shift change requests by employee ID
  Future<List<ShiftChangeRequestModel>> getShiftChangeRequestsByEmployeeId(
    String employeeId,
  ) async {
    try {
      final response = await _httpService.request(
        '/api/v1/shift-change-requests/employee/$employeeId',
        method: HttpMethod.get,
      );

      if (response.success) {
        final data = response.data['data']['shiftChangeRequests'] as List;
        return data.map((e) => ShiftChangeRequestModel.fromJson(e)).toList();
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
        response: null,
      );
    }
  }

  // Get single shift change request by ID
  Future<ShiftChangeRequestModel> getShiftChangeRequestById(String id) async {
    try {
      final response = await _httpService.request(
        '/api/v1/shift-change-requests/$id',
        method: HttpMethod.get,
      );

      if (response.success) {
        final data = response.data['data']['shiftChangeRequest'];
        return ShiftChangeRequestModel.fromJson(data);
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
        response: null,
      );
    }
  }

  // Create shift change request
  Future<ShiftChangeRequestModel> createShiftChangeRequest({
    required String employeeId,
    required String shiftDate,
    required String currentShift,
    required String requestedShift,
    required String effectedDate,
    required String reasonForChange,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'shiftDate': shiftDate,
        'currentShift': currentShift,
        'requestedShift': requestedShift,
        'effectedDate': effectedDate,
        'reasonForChange': reasonForChange,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/shift-change-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['shiftChangeRequest'];
        return ShiftChangeRequestModel.fromJson(data);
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
        response: null,
      );
    }
  }

  // Update shift change request
  Future<ShiftChangeRequestModel> updateShiftChangeRequest({
    required String id,
    String? shiftDate,
    String? currentShift,
    String? requestedShift,
    String? effectedDate,
    String? reasonForChange,
    String? requestedSlot,
    String? status,
  }) async {
    try {
      // Prepare payload with only provided fields
      final payload = <String, dynamic>{};

      if (shiftDate != null) payload['shiftDate'] = shiftDate;
      if (currentShift != null) payload['currentShift'] = currentShift;
      if (requestedShift != null) payload['requestedShift'] = requestedShift;
      if (effectedDate != null) payload['effectedDate'] = effectedDate;
      if (reasonForChange != null) payload['reasonForChange'] = reasonForChange;
      if (requestedSlot != null) payload['requestedSlot'] = requestedSlot;
      if (status != null) payload['status'] = status;

      final response = await _httpService.request(
        '/api/v1/shift-change-requests/$id',
        method: HttpMethod.put,
        payload: payload,
      );

      if (response.success) {
        final data = response.data['data']['shiftChangeRequest'];
        return ShiftChangeRequestModel.fromJson(data);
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
        response: null,
      );
    }
  }

  // Delete shift change request
  Future<void> deleteShiftChangeRequest(String id) async {
    try {
      final response = await _httpService.request(
        '/api/v1/shift-change-requests/$id',
        method: HttpMethod.delete,
      );

      if (!response.success) {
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
        response: null,
      );
    }
  }
}
