import 'package:campaign_manager/model/dashboard_model.dart';

import '../core/services/http_service.dart';

class DashboardRepository {
  static final DashboardRepository instance = DashboardRepository._();

  factory DashboardRepository() => instance;

  DashboardRepository._();

  final _httpService = HttpService();

  Future<DashboardModel> getDashboardData() async {
    try {
      final response = await _httpService.request(
        '/api/v1/dashboard/overview-kpis',
        method: HttpMethod.get,
      );

      if (response.success) {
        final data = response.data['data'];
        return DashboardModel.fromJson(data);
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
