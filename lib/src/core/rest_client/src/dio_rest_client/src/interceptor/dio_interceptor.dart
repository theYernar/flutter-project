import 'dart:io';

import 'package:dio/dio.dart';
import 'package:sartoria/src/core/utils/talker_logger_util.dart';

/// Translates Dio errors into human-readable messages and rejects them
/// further down the chain.
class DioInterceptor extends Interceptor {
  const DioInterceptor({this.onUnauthorized});

  final void Function()? onUnauthorized;

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final errorMessage = _parseDioError(err);

    if ((err.response?.statusCode ?? 0) == HttpStatus.unauthorized) {
      onUnauthorized?.call();
    }

    return handler.reject(
      DioException(
        error: err,
        message: errorMessage,
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
      ),
    );
  }

  String _parseDioError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    switch (statusCode) {
      case HttpStatus.unauthorized:
        return _extractMessage(data) ?? 'Сессия истекла. Войдите снова.';
      case HttpStatus.notFound:
        return 'Данные не найдены.';
      case HttpStatus.unprocessableEntity:
        return _extractFirstValidationError(data) ?? 'Проверьте введённые данные.';
      case HttpStatus.tooManyRequests:
        final retryAfter = int.tryParse(error.response?.headers.value('retry-after') ?? '');
        if (retryAfter != null && retryAfter > 0) {
          return 'Слишком много запросов. Повторите через $retryAfter сек.';
        }
        return 'Слишком много запросов. Попробуйте чуть позже.';
      case HttpStatus.requestEntityTooLarge:
        return 'Файл слишком большой.';
      case HttpStatus.internalServerError:
        return _extractMessage(data) ?? 'Ошибка сервера. Попробуйте позже.';
      default:
        final extracted = _extractFirstValidationError(data) ?? _extractMessage(data);
        if (extracted != null) return extracted;
        TalkerLoggerUtil.talker.error(
          'HTTP NetworkException | Status: $statusCode | Type: ${error.type.name}',
        );
        return statusCode != null
            ? 'Ошибка сети ($statusCode)'
            : 'Нет подключения к серверу. Проверьте интернет.';
    }
  }

  String? _extractFirstValidationError(Object? data) {
    if (data is! Map) return null;
    final errors = data['errors'];
    if (errors is! Map) return null;

    for (final value in errors.values) {
      if (value is List && value.isNotEmpty) {
        final first = value.first;
        if (first is String && first.trim().isNotEmpty) {
          return first.trim();
        }
      } else if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return null;
  }

  String? _extractMessage(Object? data) {
    if (data is Map) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) {
        return message.trim();
      }
    }
    return null;
  }
}
