import 'package:dio/dio.dart';
import 'package:humdard/utility/utils/utils.dart';

class DioConfig {
  static DioConfig? _instance;
  factory DioConfig.getInstance() {
    _instance ??= DioConfig._();
    return _instance!;
  }

  DioConfig._();

  Dio getDio() {
    final options = BaseOptions(
      baseUrl: devUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: kHeaders,
      receiveDataWhenStatusError: true,
    );
    var dio = Dio(options);
    dio.interceptors.add(LogInterceptor(
        requestBody: true,
        request: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true));

    return dio;
  }
}
