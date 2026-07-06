import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';
import '../constants/app_constants.dart';

class ErrorHandler {
  ErrorHandler._();

  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is ServerException) {
      return ServerFailure(error.message ?? AppConstants.serverFailureMsg, statusCode: error.statusCode);
    } else if (error is NetworkException) {
      return NetworkFailure(error.message);
    } else if (error is CacheException) {
      return CacheFailure(error.message);
    } else if (error is AuthenticationException) {
      return AuthenticationFailure(error.message);
    } else if (error is Failure) {
      return error;
    } else {
      return const UnexpectedFailure(AppConstants.unexpectedFailureMsg);
    }
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Connection timed out. Please try again.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        String message = AppConstants.serverFailureMsg;

        if (responseData is Map && responseData.containsKey('message')) {
          message = responseData['message'].toString();
        } else if (responseData is Map && responseData.containsKey('error')) {
          message = responseData['error'].toString();
        }

        return ServerFailure(message, statusCode: statusCode);
      case DioExceptionType.cancel:
        return const UnexpectedFailure('Request was cancelled.');
      case DioExceptionType.connectionError:
        return const NetworkFailure(AppConstants.networkFailureMsg);
      default:
        return const UnexpectedFailure(AppConstants.unexpectedFailureMsg);
    }
  }
}
