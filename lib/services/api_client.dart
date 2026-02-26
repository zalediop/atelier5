import 'package:dio/dio.dart';

class ApiClient {
  static final _dio = Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));

  static Dio get instance => _dio;
}
