import 'package:dartx/dartx.dart';
import 'package:dio/dio.dart';
import 'package:news_app/core/datasource/remote_data/api_config.dart';

class ApiService {
  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: 10.seconds,
        receiveTimeout: 10.seconds,
        sendTimeout: 10.seconds,
        contentType: ApiConfig.contentType,
        headers: {ApiConfig.xApiKey: ApiConfig.apiKey},
      ),
    );
  }
  // Single Instance
  static final ApiService _instance = ApiService._internal();

  // Factory Constructor
  factory ApiService() {
    return _instance;
  }

  late final Dio _dio;

  Future<Response> get({
    required String endpoint,
    required Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(endpoint, queryParameters: queryParameters);
  }
}
