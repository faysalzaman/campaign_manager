import 'package:campaign_manager/model/department_model.dart';

import '../core/services/http_service.dart';

class DepartmentRepository {
  static final DepartmentRepository instance = DepartmentRepository._();

  factory DepartmentRepository() => instance;

  DepartmentRepository._();

  final _httpService = HttpService();

  Future<DepartmentModel> getDepartmentDropdown() async {
    try {
      final response = await _httpService.request(
        '/api/v1/departments/dropdown',
        method: HttpMethod.get,
      );

      if (response.success) {
        return DepartmentModel.fromJson(response.data);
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
