import 'package:campaign_manager/model/salary_certificate_request_model.dart';

import '../core/services/http_service.dart';

class SalaryRequestRepository {
  static final SalaryRequestRepository instance = SalaryRequestRepository._();

  factory SalaryRequestRepository() => instance;

  SalaryRequestRepository._();

  final _httpService = HttpService();

  Future<SalaryRequestModel> createSalaryRequest({
    required String employeeId,
    required String purpose,
    required String documentType,
    required String recipientDetails,
    required String additionalNotes,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'purpose': purpose,
        'documentType': documentType,
        'recipientDetails': recipientDetails,
        'additionalNotes': additionalNotes,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/salary-certificates',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['salaryCertificate'];
        return SalaryRequestModel.fromJson(data);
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
