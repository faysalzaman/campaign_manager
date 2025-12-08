import 'package:campaign_manager/model/training_request_model.dart';

import '../core/services/http_service.dart';

class TrainingRequestRepository {
  static final TrainingRequestRepository instance =
      TrainingRequestRepository._();

  factory TrainingRequestRepository() => instance;

  TrainingRequestRepository._();

  final _httpService = HttpService();

  Future<TrainingRequestModel> createTrainingRequest({
    required String employeeId,
    required String trainingType,
    required String trainingName,
    required DateTime startDate,
    required DateTime endDate,
    required String benefits,
    required String requestedSlot,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'trainingType': trainingType,
        'trainingName': trainingName,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'benefits': benefits,
        'requestedSlot': requestedSlot,
      };

      final response = await _httpService.request(
        '/api/v1/training-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['trainingRequest'];
        return TrainingRequestModel.fromJson(data);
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
}
