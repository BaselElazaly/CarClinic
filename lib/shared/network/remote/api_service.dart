import 'package:dio/dio.dart';


class ApiService {
  final Dio _dio;

  ApiService(String token)
      : _dio = Dio(
    BaseOptions(
      baseUrl: 'http://agri-lens.runasp.net/',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ),
  );

  Future<Response> updateDelayTime({
    required int farmId,
    required int newDelayTime,
  }) async {
    return await _dio.put(
      'api/Setting/$farmId',
      queryParameters: {
        'newDelayTime': newDelayTime,
      },
    );
  }

}


