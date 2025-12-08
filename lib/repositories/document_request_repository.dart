import 'package:campaign_manager/model/document_request_model.dart';

import '../core/services/http_service.dart';

class DocumentRequestRepository {
  static final DocumentRequestRepository instance =
      DocumentRequestRepository._();

  factory DocumentRequestRepository() => instance;

  DocumentRequestRepository._();

  final _httpService = HttpService();

  Future<DocumentRequestModel> createDocumentRequest({
    required String employeeId,
    required String requestedSlot,
    required String documentType,
    required String purpose,
    required String urgencyLevel,
    required String additionalDetails,
  }) async {
    try {
      // Prepare payload as Map
      final payload = <String, dynamic>{
        'employeeId': employeeId,
        'requestedSlot': requestedSlot,
        'documentType': documentType,
        'purpose': purpose,
        'urgencyLevel': urgencyLevel,
        'additionalDetails': additionalDetails,
      };

      final response = await _httpService.request(
        '/api/v1/document-requests',
        method: HttpMethod.post,
        payload: payload,
        onSendProgress: (int sent, int total) {
          print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      if (response.success) {
        final data = response.data['data']['documentRequest'];
        return DocumentRequestModel.fromJson(data);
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
