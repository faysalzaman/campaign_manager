import 'package:campaign_manager/model/overtime_request_model.dart';

import '../core/services/http_service.dart';

class OvertimeRequestRepository {
  static final OvertimeRequestRepository instance =
      OvertimeRequestRepository._();

  factory OvertimeRequestRepository() => instance;

  OvertimeRequestRepository._();

  final _httpService = HttpService();

  Future<OvertimeRequestModel> createOvertimeRequest({
    required String employeeId,
    required int hoursRequested,
    required String reasonForOverTime,
    required String startDate,
    required String endDate,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'hoursRequested': hoursRequested,
        'reasonForOverTime': reasonForOverTime,
        'startDate': startDate,
        'endDate': endDate,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/overtime-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['overTimeRequest'];
        return OvertimeRequestModel.fromJson(data);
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
