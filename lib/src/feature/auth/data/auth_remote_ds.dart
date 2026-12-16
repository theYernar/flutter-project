import 'package:sartoria/src/core/rest_client/rest_client.dart';

abstract interface class IAuthRemoteDS {}

final class AuthRemoteDS implements IAuthRemoteDS {
  const AuthRemoteDS({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;
}
