import 'package:campaign_manager/model/time_slot_model.dart';

import '../core/services/http_service.dart';

class TimeSlotRepository {
  static final TimeSlotRepository instance = TimeSlotRepository._();

  factory TimeSlotRepository() => instance;

  TimeSlotRepository._();

  final _httpService = HttpService();

  Future<List<TimeSlotModel>> getTimeSlotByDate(String date) async {
    try {
      final formattedDate = DateTime.parse(date).toIso8601String();
      final response = await _httpService.request(
        '/api/v1/time-slots/date/$formattedDate',
        method: HttpMethod.get,
      );

      if (response.success) {
        final data = response.data['data']['timeSlots'] as List;
        return data.map((e) => TimeSlotModel.fromJson(e)).toList();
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
