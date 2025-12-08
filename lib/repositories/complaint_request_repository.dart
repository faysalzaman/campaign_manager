import 'package:campaign_manager/model/compliant_request_model.dart';

import '../core/services/http_service.dart';

class ComplaintRequestRepository {
  static final ComplaintRequestRepository instance =
      ComplaintRequestRepository._();

  factory ComplaintRequestRepository() => instance;

  ComplaintRequestRepository._();

  final _httpService = HttpService();

  Future<CompliantRequestModel> createComplaintRequest({
    required String employeeId,
    required String complaintType,
    required String description,
    required String involvedParties,
    required String desiredResolution,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map - only include required fields
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'complaintType': complaintType,
        'description': description,
        'involvedParties': involvedParties,
        'desiredResolution': desiredResolution,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/complaint-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['complaintRequest'];
        return CompliantRequestModel.fromJson(data);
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
}
