import 'package:campaign_manager/model/payroll_inquiry_request_model.dart';

import '../core/services/http_service.dart';

class PayrollInquiryRequestRepository {
  static final PayrollInquiryRequestRepository instance =
      PayrollInquiryRequestRepository._();

  factory PayrollInquiryRequestRepository() => instance;

  PayrollInquiryRequestRepository._();

  final _httpService = HttpService();

  Future<PayrollInquiryRequestModel> createPayrollInquiryRequest({
    required String employeeId,
    required String inquiryType,
    required String payPeriod,
    required String specificQuestion,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'inquiryType': inquiryType,
        'payPeriod': payPeriod,
        'specificQuestion': specificQuestion,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/payroll-inquiries',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['payrollInquiry'];
        return PayrollInquiryRequestModel.fromJson(data);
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
