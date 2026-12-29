import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

abstract interface class IAuthRemoteDS {
  Future<AppSettingsDTO?> getSettings();

  Future<void> logout();

  Future<PhoneCodeResponseDTO> sendPhoneCode({required String phone});

  Future<PhoneVerifyResponseDTO> verifyPhoneCode({
    required String phone,
    required String code,
    String? deviceName,
  });

  Future<AuthResponseDTO> registerWithPhone({
    required String registrationToken,
    required String name,
    required bool terms,
    String? deviceName,
  });

  Future<Map<String, dynamic>> syncGuestLists({
    required List<Map<String, dynamic>> cart,
    required List<String> favorites,
    required List<String> looks,
  });

  Future<void> registerPushToken({required String token, required String platform});

  Future<void> deletePushToken();
}

final class AuthRemoteDS implements IAuthRemoteDS {
  const AuthRemoteDS({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<AppSettingsDTO?> getSettings() async {
    try {
      final response = await _restClient.get('/api/v1/settings');
      return AppSettingsDTO.fromJson(response);
    } on Object catch (error) {
      if (isNotFoundError(error)) return null;
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await _restClient.post('/api/v1/auth/logout', body: const <String, Object?>{});
  }

  @override
  Future<PhoneCodeResponseDTO> sendPhoneCode({required String phone}) async {
    final response = await _restClient.post('/api/v1/auth/phone', body: {'phone': phone});
    return PhoneCodeResponseDTO.fromJson(response);
  }

  @override
  Future<PhoneVerifyResponseDTO> verifyPhoneCode({
    required String phone,
    required String code,
    String? deviceName,
  }) async {
    final response = await _restClient.post(
      '/api/v1/auth/phone/verify',
      body: {
        'phone': phone,
        'code': code,
        if (deviceName != null && deviceName.isNotEmpty) 'device_name': deviceName,
      },
    );
    return PhoneVerifyResponseDTO.fromJson(response);
  }

  @override
  Future<AuthResponseDTO> registerWithPhone({
    required String registrationToken,
    required String name,
    required bool terms,
    String? deviceName,
  }) async {
    final response = await _restClient.post(
      '/api/v1/auth/phone/register',
      body: {
        'registration_token': registrationToken,
        'name': name,
        'terms': terms,
        if (deviceName != null && deviceName.isNotEmpty) 'device_name': deviceName,
      },
    );
    return AuthResponseDTO.fromJson(response);
  }

  @override
  Future<Map<String, dynamic>> syncGuestLists({
    required List<Map<String, dynamic>> cart,
    required List<String> favorites,
    required List<String> looks,
  }) async {
    final response = await _restClient.post(
      '/api/v1/account/guest-lists',
      body: {'cart': cart, 'favorites': favorites, 'looks': looks},
    );
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<void> registerPushToken({required String token, required String platform}) async {
    try {
      await _restClient.put(
        '/api/v1/account/push-token',
        body: {'token': token, 'platform': platform},
      );
    } on Object catch (error) {
      if (isNotFoundError(error)) return;
      rethrow;
    }
  }

  @override
  Future<void> deletePushToken() async {
    try {
      await _restClient.delete('/api/v1/account/push-token');
    } on Object catch (error) {
      if (isNotFoundError(error)) return;
      rethrow;
    }
  }
}
