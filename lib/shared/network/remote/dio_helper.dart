import 'package:dio/dio.dart';

class DioHelper {
  static Dio? dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'http://192.99.33.197:9999/',
        receiveDataWhenStatusError: true,
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );
  }

  static Future<Response?> getData({
    required String url,
    Map<String, dynamic>? query,
  }) async {
    return await dio?.get(url, queryParameters: query);
  }

  static Future<Response?> postData({
    required String url,
    required Map<String, dynamic> data,
  }) async {
    return await dio?.post(url, data: data);
  }
  static void setToken(String token) {
    dio?.options.headers['Authorization'] = 'Bearer $token';
  }
}
