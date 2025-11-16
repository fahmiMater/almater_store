import 'dart:ffi';

import 'package:almater_store/core/exception.dart';
import 'package:almater_store/storage/tokenStore.dart';
import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  ApiClient._(this._dio);

  factory ApiClient({required String url}) {
    final dio = Dio(
      BaseOptions(baseUrl: url, connectTimeout: Duration(seconds: 10)),
    )..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = TokenStore.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          final mapped = _mapDioExceptionToApiException(error);
        },
      ),
    );

    return ApiClient._(dio);
  }
  Dio get dio => _dio;
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      if (e.error is ApiException) throw e.error as ApiException;
      throw _mapDioExceptionToApiException(e);
    } catch (e) {
      throw UnKnownException(e.toString());
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } on DioException catch (e) {
      if (e.error is ApiException) throw e.error as ApiException;
      throw _mapDioExceptionToApiException(e);
    } catch (e) {
      throw UnKnownException(e.toString());
    }
  }

  static ApiException _mapDioExceptionToApiException(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return NetworkException('Connection timed out');
    }

    final respons = error.response;
    if (respons != null) {
      final status = respons.statusCode ?? 0;
      final data = respons.data;
      final message = (data is Map && data['message'] != null)
          ? data['message'].toString()
          : respons.statusMessage ?? "UnKnown Error";

      switch (status) {
        case 400:
          return BadRequestException(message);
        case 401:
        case 403:
          return UnauthorizedException(message);
        case 404:
          return NotFoundException(message);
        default:
          return ServerErrorException(message, code: status);
      }
    }
    return UnKnownException(error.message ?? "UnExpected Error");
  }
}
