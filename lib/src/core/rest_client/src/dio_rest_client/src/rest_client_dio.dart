import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:sartoria/src/core/rest_client/src/dio_rest_client/rest_client_dio.dart';

/// Rest client backed by [Dio].
final class RestClientDio extends RestClientBase {
  RestClientDio({required this.baseUrl, required this.dioClient}) : super(baseUrl: baseUrl);
  final DioClient dioClient;
  final String baseUrl;

  @override
  @protected
  @visibleForTesting
  Future<Map<String, Object?>> send({
    required String path,
    required String method,
    Object? body,
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) async {
    try {
      final response = await dioClient.dio.fetch(
        RequestOptions(
          path: path,
          baseUrl: baseUrl,
          data: body,
          headers: headers,
          method: method,
          contentType: body is FormData ? null : 'application/json',
          responseType: ResponseType.json,
          queryParameters: queryParams,
          sendTimeout: const Duration(milliseconds: 30000),
          receiveTimeout: const Duration(milliseconds: 30000),
          connectTimeout: const Duration(milliseconds: 30000),
        ),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode == 204 ||
          (statusCode >= 200 &&
              statusCode < 300 &&
              (response.data == null ||
                  (response.data is String && (response.data as String).trim().isEmpty)))) {
        return const <String, Object?>{};
      }

      final resp = await decodeResponse(
        response.data,
        statusCode: response.statusCode,
        returnFullData: returnFullData,
      );

      if (resp == null) {
        Error.throwWithStackTrace(
          WrongResponseTypeException(
            message: 'Unexpected response body type: ${body.runtimeType}',
            statusCode: response.statusCode,
          ),
          StackTrace.current,
        );
      }
      return resp;
    } on RestClientException {
      rethrow;
    } on DioException catch (e) {
      if ([
        DioExceptionType.connectionError,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
      ].contains(e.type)) {
        Error.throwWithStackTrace(
          ConnectionException(
            message: e.message ?? 'Connection error',
            statusCode: e.response?.statusCode,
            cause: e,
          ),
          e.stackTrace,
        );
      }

      if (e.response != null) {
        final result = await decodeResponse(
          e.response?.data,
          statusCode: e.response?.statusCode,
          returnFullData: true,
        );
        final causeMap = <String, Object?>{...?result};
        final retryAfterHeader = e.response?.headers.value('retry-after');
        final retryAfterSeconds = int.tryParse(retryAfterHeader ?? '');
        if (retryAfterSeconds != null) {
          causeMap['retry_after'] = retryAfterSeconds;
        }

        if ((e.response?.data.toString().contains('<!DOCTYPE html>') ?? false) ||
            (e.response?.data.toString().contains('html>') ?? false)) {
          Error.throwWithStackTrace(
            CustomBackendException(
              message: 'Backend returned HTML page. Error: ${e.message}',
              cause: causeMap,
              statusCode: e.response?.statusCode,
              reset: _isNeedReset(e),
            ),
            e.stackTrace,
          );
        } else {
          Error.throwWithStackTrace(
            CustomBackendException(
              message: e.message ?? 'Backend returned custom error',
              cause: causeMap,
              statusCode: e.response?.statusCode,
              reset: _isNeedReset(e),
            ),
            e.stackTrace,
          );
        }
      }
      Error.throwWithStackTrace(
        ClientException(
          message:
              (e.response?.data as Map<String, dynamic>?)?['message'] as String? ??
              e.message ??
              'Client exception',
          statusCode: e.response?.statusCode,
          cause: e,
          reset: _isNeedReset(e),
        ),
        e.stackTrace,
      );
    } on Object catch (e, stack) {
      Error.throwWithStackTrace(ClientException(message: e.toString(), cause: e), stack);
    }
  }

  @override
  Future<Map<String, Object?>> delete(
    String path, {
    Map<String, Object?>? body,
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) => send(
    path: path,
    body: body,
    method: 'DELETE',
    headers: headers,
    queryParams: queryParams,
    returnFullData: returnFullData,
  );

  @override
  Future<Map<String, Object?>> get(
    String path, {
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) => send(
    path: path,
    method: 'GET',
    headers: headers,
    queryParams: queryParams,
    returnFullData: returnFullData,
  );

  @override
  Future<Map<String, Object?>> patch(
    String path, {
    required Map<String, Object?> body,
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) => send(
    path: path,
    method: 'PATCH',
    body: body,
    headers: headers,
    queryParams: queryParams,
    returnFullData: returnFullData,
  );

  @override
  Future<Map<String, Object?>> post(
    String path, {
    required Object? body,
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) => send(
    path: path,
    method: 'POST',
    body: body,
    headers: headers,
    queryParams: queryParams,
    returnFullData: returnFullData,
  );

  @override
  Future<Map<String, Object?>> put(
    String path, {
    required Object? body,
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
    bool returnFullData = false,
  }) => send(
    path: path,
    method: 'PUT',
    body: body,
    headers: headers,
    queryParams: queryParams,
    returnFullData: returnFullData,
  );

  @override
  Future<Uint8List> getBytes(
    String path, {
    Map<String, Object?>? headers,
    Map<String, Object?>? queryParams,
  }) async {
    try {
      final response = await dioClient.dio.fetch<List<int>>(
        RequestOptions(
          path: path,
          baseUrl: baseUrl,
          method: 'GET',
          headers: headers,
          queryParameters: queryParams,
          responseType: ResponseType.bytes,
          sendTimeout: const Duration(milliseconds: 30000),
          receiveTimeout: const Duration(milliseconds: 30000),
          connectTimeout: const Duration(milliseconds: 30000),
        ),
      );

      final data = response.data;
      if (data == null) {
        Error.throwWithStackTrace(
          WrongResponseTypeException(
            message: 'Unexpected empty binary response',
            statusCode: response.statusCode,
          ),
          StackTrace.current,
        );
      }

      return Uint8List.fromList(data);
    } on RestClientException {
      rethrow;
    } on DioException catch (e) {
      if ([
        DioExceptionType.connectionError,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
      ].contains(e.type)) {
        Error.throwWithStackTrace(
          ConnectionException(
            message: e.message ?? 'Connection error',
            statusCode: e.response?.statusCode,
            cause: e,
          ),
          e.stackTrace,
        );
      }

      Map<String, Object?>? result;
      try {
        result = await decodeResponse(
          e.response?.data,
          statusCode: e.response?.statusCode,
          returnFullData: true,
        );
      } catch (_) {}

      Error.throwWithStackTrace(
        CustomBackendException(
          message: e.message ?? 'Backend returned custom error',
          cause: result ?? {},
          statusCode: e.response?.statusCode,
          reset: _isNeedReset(e),
        ),
        e.stackTrace,
      );
    } on Object catch (e, stack) {
      Error.throwWithStackTrace(ClientException(message: e.toString(), cause: e), stack);
    }
  }

  bool _isNeedReset(DioException error) {
    try {
      if (error.response != null &&
          error.response!.data != null &&
          error.response!.data is Map<String, dynamic>) {
        final responseDataMap = error.response!.data as Map<String, dynamic>;
        return (((responseDataMap['data'] as Map<String, dynamic>?)?['reset'] as List?) ?? [])
            .isNotEmpty;
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
