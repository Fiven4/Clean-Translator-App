import 'package:dio/dio.dart';
import 'dio_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiClient {
  final Dio dio;

  ApiClient() : dio = Dio() {
    dio.interceptors.addAll([
      AppInterceptors(),
      PrettyDioLogger(requestBody: true, responseBody: true),
    ]);
  }
}

