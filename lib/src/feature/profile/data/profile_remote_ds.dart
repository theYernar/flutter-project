import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/profile/data/profile_mock_data.dart';

abstract interface class IProfileRemoteDS {
  Future<Map<String, dynamic>> getProfileData();
}

final class ProfileRemoteDSImpl implements IProfileRemoteDS {
  const ProfileRemoteDSImpl({required this.restClient});

  final IRestClient restClient;

  @override
  Future<Map<String, dynamic>> getProfileData() async {
    // TODO: Replace mock response with `restClient.get('/api/profile')`.
    return profileMockData;
  }
}
