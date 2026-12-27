import 'package:sartoria/src/core/rest_client/rest_client.dart';

/// Extracts a user-facing message from any error.
///
/// For HTTP 422 validation errors, prefers Russian field messages from
/// `errors` over the generic `message` field (per ELEMENTO API v1 contract).
String errorMessageOf(Object error) {
  if (error is RestClientException) {
    final fields = fieldErrorsOf(error);
    if (fields.isNotEmpty) {
      return fields.values.first;
    }

    final message = error.message.trim();
    if (message.isNotEmpty) return message;

    final cause = error.cause;
    if (cause is Map) {
      final causeMessage = cause['message'];
      if (causeMessage is String && causeMessage.trim().isNotEmpty) {
        return causeMessage.trim();
      }
    }
  }

  return error.toString();
}

/// Extracts per-field validation errors from an HTTP 422 [RestClientException].
///
/// Example backend payload:
/// `{"errors": {"phone": ["Введите номер Казахстана..."], "media": ["..."]}}`
Map<String, String> fieldErrorsOf(Object error) {
  if (error is! RestClientException) return const {};

  final cause = error.cause;
  if (cause is! Map) return const {};

  final rawErrors = cause['errors'];
  if (rawErrors is! Map) return const {};

  final result = <String, String>{};
  for (final entry in rawErrors.entries) {
    final key = '${entry.key}';
    final value = entry.value;
    if (value is List && value.isNotEmpty) {
      final first = value.first;
      if (first is String && first.trim().isNotEmpty) {
        result[key] = first.trim();
      }
    } else if (value is String && value.trim().isNotEmpty) {
      result[key] = value.trim();
    }
  }

  return result;
}

/// Extracts `Retry-After` duration in seconds from an HTTP 429 error, if present.
int? retryAfterSecondsOf(Object error) {
  if (error is! RestClientException) return null;
  final cause = error.cause;
  if (cause is! Map) return null;
  final retryAfter = cause['retry_after'];
  if (retryAfter is int && retryAfter > 0) return retryAfter;
  if (retryAfter is String) return int.tryParse(retryAfter);
  return null;
}

/// Returns `true` when [error] represents an HTTP 404 Not Found response.
bool isNotFoundError(Object error) => error is RestClientException && error.statusCode == 404;
