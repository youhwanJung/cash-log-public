import 'package:cash_log_app/env_keys.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'api_service.dart';
import 'dio_client.dart';

@module
abstract class NetworkModule {
  @lazySingleton
  Dio dio() {
    final baseUrl = dotenv.env[EnvKeys.baseUrl]; //PRD

    if (baseUrl == null || baseUrl.isEmpty) {
      throw Exception("Base URL is not defined in ..env");
    }

    return DioClient.createDio(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: 40),
      receiveTimeout: Duration(seconds: 40),
    );
  }

  @lazySingleton
  ApiService apiService(Dio dio) {
    return ApiService(dio);
  }
}
