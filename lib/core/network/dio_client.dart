import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_getx_app/core/enums/app_enums.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../config/app_config.dart';
import '../constants/app_constants.dart';
import 'api_result.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

class DioClient {
  late final Dio _dio;

  DioClient()
    : _dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.baseUrl,
          connectTimeout: const Duration(milliseconds: AppConstants.connectTimeout),
          receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
          contentType: Headers.jsonContentType,
          responseType: ResponseType.json,
        ),
      ) {
    _dio.interceptors.addAll([AuthInterceptor(), RetryInterceptor(_dio)]);

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(requestHeader: true, requestBody: true, responseHeader: false, responseBody: true, error: true, compact: true, maxWidth: 90),
      );
    }
  }

  /// Single dynamic request method supporting all HTTP methods via [HttpMethod].
  Future<Result<T>> request<T>(
    String path, {
    required HttpMethod method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
    void Function(int sent, int total)? onSendProgress,
    void Function(int received, int total)? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.request(
        path,
        data: data,
        queryParameters: queryParameters,
        options: (options ?? Options()).copyWith(method: method.name.toUpperCase()),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      final responseData = response.data;
      final result = fromJson != null ? fromJson(responseData) : responseData as T;
      return Result.success(result);
    } on DioException catch (e) {
      return Result.failure(_mapDioError(e));
    } catch (e) {
      return Result.failure(AppFailure(message: e.toString(), originalException: e));
    }
  }

  AppFailure _mapDioError(DioException e) {
    return AppFailure(message: e.message ?? 'Something went wrong', statusCode: e.response?.statusCode, originalException: e);
  }

  // ─── Convenience wrappers ────────────────────────────────────────

  Future<Result<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(path, method: HttpMethod.get, queryParameters: queryParameters, options: options, fromJson: fromJson, cancelToken: cancelToken);
  }

  Future<Result<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(
      path,
      method: HttpMethod.post,
      data: data,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Result<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(
      path,
      method: HttpMethod.put,
      data: data,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Result<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(
      path,
      method: HttpMethod.patch,
      data: data,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Result<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(
      path,
      method: HttpMethod.delete,
      data: data,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Result<T>> upload<T>(
    String path,
    FormData formData, {
    void Function(int sent, int total)? onSendProgress,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) {
    return request<T>(path, method: HttpMethod.post, data: formData, onSendProgress: onSendProgress, fromJson: fromJson, cancelToken: cancelToken);
  }
}
