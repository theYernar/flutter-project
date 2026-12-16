import 'package:sartoria/src/feature/profile/data/profile_remote_ds.dart';

abstract interface class IProfileRepository {
  Future<Map<String, dynamic>> getProfileData();
}

final class ProfileRepositoryImpl implements IProfileRepository {
  const ProfileRepositoryImpl({required this._remoteDS});

  final IProfileRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getProfileData() {
    return _remoteDS.getProfileData();
  }
}
