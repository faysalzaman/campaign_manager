import 'package:campaign_manager/model/hr_service_request_model.dart';

import '../core/services/http_service.dart';

class HrServiceRequestRepository {
  static final HrServiceRequestRepository instance =
      HrServiceRequestRepository._();

  factory HrServiceRequestRepository() => instance;

  HrServiceRequestRepository._();

  final _httpService = HttpService();

  Future<HrServiceRequestModel> createHrServiceRequest({
    required String employeeId,
    required String requestedSlot,
    required String serviceType,
    required String detailedDescription,
    required String urgencyLevel,
    required String contactMethod,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'requestedSlot': requestedSlot,
        'serviceType': serviceType,
        'detailedDescription': detailedDescription,
        'urgencyLevel': urgencyLevel,
        'contactMethod': contactMethod,
      };

      final response = await _httpService.request(
        '/api/v1/hr-services-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['hrServicesRequest'];
        return HrServiceRequestModel.fromJson(data);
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
