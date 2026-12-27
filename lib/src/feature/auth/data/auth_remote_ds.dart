import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

abstract interface class IAuthRemoteDS {
  Future<AppSettingsDTO?> getSettings();

  Future<AuthResponseDTO> login({
    required String channel,
    String? phone,
    String? email,
    required String password,
    String? deviceName,
  });

  Future<AuthResponseDTO> register({
    required String channel,
    String? phone,
    String? email,
    required String password,
    String? name,
    String? gender,
    String? deviceName,
  });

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
  Future<AuthResponseDTO> login({
    required String channel,
    String? phone,
    String? email,
    required String password,
    String? deviceName,
  }) async {
    final response = await _restClient.post(
      '/api/v1/auth/login',
      body: {
        'channel': channel,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        if (email != null && email.isNotEmpty) 'email': email,
        'password': password,
        if (deviceName != null && deviceName.isNotEmpty) 'device_name': deviceName,
      },
    );
    return AuthResponseDTO.fromJson(response);
  }

  @override
  Future<AuthResponseDTO> register({
    required String channel,
    String? phone,
    String? email,
    required String password,
    String? name,
    String? gender,
    String? deviceName,
  }) async {
    final response = await _restClient.post(
      '/api/v1/auth/register',
      body: {
        'channel': channel,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        if (email != null && email.isNotEmpty) 'email': email,
        'password': password,
        if (name != null && name.isNotEmpty) 'name': name,
        if (gender != null && gender.isNotEmpty) 'gender': gender,
        if (deviceName != null && deviceName.isNotEmpty) 'device_name': deviceName,
      },
    );
    return AuthResponseDTO.fromJson(response);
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
}
