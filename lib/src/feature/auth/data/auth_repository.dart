import 'dart:async';

import 'package:sartoria/src/feature/auth/data/auth_remote_ds.dart';
import 'package:sartoria/src/feature/auth/database/auth_dao.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';

abstract interface class IAuthRepository {
  bool get isAuthenticated;

  String? get accessToken;

  String? get currentUserName;

  Stream<void> get sessionExpired;

  Future<void> saveLocalSession({required String userName});

  Future<void> logout();

  void notifySessionExpired();

  Future<void> dispose();
}

final class AuthRepository implements IAuthRepository {
  AuthRepository({required this._authDao, required this._remoteDS});

  final IAuthDao _authDao;
  // ignore: unused_field
  final IAuthRemoteDS _remoteDS;
  final StreamController<void> _sessionExpiredController = StreamController<void>.broadcast();
  String? _currentUserName;

  @override
  bool get isAuthenticated => accessToken?.isNotEmpty ?? false;

  @override
  String? get accessToken => _readAccessToken();

  @override
  String? get currentUserName => _currentUserName;

  @override
  Stream<void> get sessionExpired => _sessionExpiredController.stream;

  // ignore: unused_element
  Future<AuthResponseDTO> _saveAccessTokenFromAuthResponse(
    AuthResponseDTO authResponse, {
    required String missingTokenMessage,
  }) async {
    final accessToken = authResponse.token?.accessToken;
    if (accessToken == null || accessToken.isEmpty) {
      throw StateError('$missingTokenMessage response did not include access token');
    }

    await _saveAccessToken(accessToken);
    return authResponse;
  }

  @override
  Future<void> saveLocalSession({required String userName}) async {
    final trimmedName = userName.trim();
    _currentUserName = trimmedName.isEmpty ? null : trimmedName;
    await _saveAccessToken('local_session');
  }

  @override
  Future<void> logout() {
    _currentUserName = null;
    return _authDao.session.remove();
  }

  @override
  void notifySessionExpired() {
    if (!_sessionExpiredController.isClosed) {
      _sessionExpiredController.add(null);
    }
  }

  @override
  Future<void> dispose() => _sessionExpiredController.close();

  String? _readAccessToken() {
    final session = _authDao.session.value?.trim();
    if (session == null || session.isEmpty) return null;
    return session;
  }

  Future<void> _saveAccessToken(String accessToken) async {
    await _authDao.session.setValue(accessToken);
  }
}
