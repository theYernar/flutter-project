import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/data/auth_remote_ds.dart';
import 'package:sartoria/src/feature/auth/database/auth_dao.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/auth/model/user_dto.dart';

abstract interface class IAuthRepository {
  bool get isAuthenticated;

  String? get accessToken;

  String? get currentUserName;

  UserDTO? get currentCustomer;

  AppSettingsDTO? get cachedSettings;

  Stream<void> get sessionExpired;

  Future<AppSettingsDTO?> getSettings({bool forceRefresh = false});

  Future<PhoneCodeResponseDTO> sendPhoneCode({required String phone});

  Future<PhoneVerifyResponseDTO> verifyPhoneCode({required String phone, required String code});

  Future<AuthResponseDTO> registerWithPhone({
    required String registrationToken,
    required String name,
    bool terms = true,
  });

  Future<void> syncGuestLists({
    required List<Map<String, dynamic>> cart,
    required List<String> favorites,
    required List<String> looks,
  });

  Future<void> syncPushToken({String? token});

  Future<void> deletePushToken();

  Future<void> updateSessionToken(String token, {UserDTO? customer});

  void updateCachedCustomer(UserDTO customer);

  Future<void> logout({bool revokeOnServer = true});

  void notifySessionExpired();

  Future<void> dispose();
}

final class AuthRepository implements IAuthRepository {
  AuthRepository({required this._authDao, required this._remoteDS});

  final IAuthDao _authDao;
  final IAuthRemoteDS _remoteDS;
  final StreamController<void> _sessionExpiredController = StreamController<void>.broadcast();

  UserDTO? _currentCustomer;
  AppSettingsDTO? _cachedSettings;
  bool _hasFetchedSettings = false;

  String get _deviceName => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'iPhone',
    TargetPlatform.android => 'Android',
    TargetPlatform.macOS => 'macOS',
    _ => 'Mobile App',
  };

  String? get _pushPlatform => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'ios',
    TargetPlatform.android => 'android',
    _ => null,
  };

  @override
  bool get isAuthenticated => accessToken?.isNotEmpty ?? false;

  @override
  String? get accessToken => _readAccessToken();

  @override
  String? get currentUserName {
    final name = _currentCustomer?.name?.trim();
    return (name == null || name.isEmpty) ? null : name;
  }

  @override
  UserDTO? get currentCustomer => _currentCustomer;

  @override
  AppSettingsDTO? get cachedSettings => _cachedSettings;

  @override
  Stream<void> get sessionExpired => _sessionExpiredController.stream;

  @override
  Future<AppSettingsDTO?> getSettings({bool forceRefresh = false}) async {
    if (_hasFetchedSettings && !forceRefresh) return _cachedSettings;
    try {
      _cachedSettings = await _remoteDS.getSettings();
    } finally {
      _hasFetchedSettings = true;
    }
    return _cachedSettings;
  }

  @override
  Future<PhoneCodeResponseDTO> sendPhoneCode({required String phone}) {
    return _remoteDS.sendPhoneCode(phone: phone.toApiPhone());
  }

  @override
  Future<PhoneVerifyResponseDTO> verifyPhoneCode({
    required String phone,
    required String code,
  }) async {
    final response = await _remoteDS.verifyPhoneCode(
      phone: phone.toApiPhone(),
      code: code.trim(),
      deviceName: _deviceName,
    );

    if (response.registered == true) {
      final token = response.token;
      if (token != null && token.isNotEmpty) {
        await updateSessionToken(token, customer: response.customer);
      }
    }

    return response;
  }

  @override
  Future<AuthResponseDTO> registerWithPhone({
    required String registrationToken,
    required String name,
    bool terms = true,
  }) async {
    final response = await _remoteDS.registerWithPhone(
      registrationToken: registrationToken,
      name: name.trim(),
      terms: terms,
      deviceName: _deviceName,
    );
    return _persistAuthResponse(response, actionName: 'registerWithPhone');
  }

  @override
  Future<void> syncGuestLists({
    required List<Map<String, dynamic>> cart,
    required List<String> favorites,
    required List<String> looks,
  }) async {
    if (cart.isEmpty && favorites.isEmpty && looks.isEmpty) return;
    await _remoteDS.syncGuestLists(cart: cart, favorites: favorites, looks: looks);
  }

  @override
  Future<void> syncPushToken({String? token}) async {
    final normalized = (token ?? _authDao.deviceToken.value)?.trim();
    if (normalized == null || normalized.isEmpty) return;
    if (token != null && token.trim().isNotEmpty) {
      await _authDao.deviceToken.setValue(normalized);
    }
    final platform = _pushPlatform;
    if (!isAuthenticated || platform == null) return;
    await _remoteDS.registerPushToken(token: normalized, platform: platform);
  }

  @override
  Future<void> deletePushToken() async {
    if (!isAuthenticated) return;
    await _remoteDS.deletePushToken();
  }

  @override
  Future<void> updateSessionToken(String token, {UserDTO? customer}) async {
    if (customer != null) {
      _currentCustomer = customer;
    }
    await _saveAccessToken(token);
  }

  @override
  void updateCachedCustomer(UserDTO customer) {
    _currentCustomer = customer;
  }

  @override
  Future<void> logout({bool revokeOnServer = true}) async {
    if (revokeOnServer && isAuthenticated) {
      try {
        await _remoteDS.logout();
      } on Object {
        // Best-effort server revocation; always clear local token.
      }
    }
    _currentCustomer = null;
    await _authDao.session.remove();
  }

  @override
  void notifySessionExpired() {
    if (!_sessionExpiredController.isClosed) {
      _sessionExpiredController.add(null);
    }
  }

  @override
  Future<void> dispose() => _sessionExpiredController.close();

  Future<AuthResponseDTO> _persistAuthResponse(
    AuthResponseDTO response, {
    required String actionName,
  }) async {
    final token = response.token;
    if (token == null || token.isEmpty) {
      throw StateError('$actionName response did not include access token');
    }
    await updateSessionToken(token, customer: response.customer);
    return response;
  }

  String? _readAccessToken() {
    final session = _authDao.session.value?.trim();
    if (session == null || session.isEmpty) return null;
    return session;
  }

  Future<void> _saveAccessToken(String accessToken) async {
    await _authDao.session.setValue(accessToken);
  }
}
