import 'package:sartoria/src/feature/selection/data/selection_remote_ds.dart';

abstract interface class ISelectionRepository {
  Future<Map<String, dynamic>> getSelectionData();

  Future<Map<String, dynamic>> generateTryOn({
    required String garmentId,
    required bool useUserPhoto,
  });
}

final class SelectionRepositoryImpl implements ISelectionRepository {
  const SelectionRepositoryImpl({required this._remoteDS});

  final ISelectionRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getSelectionData() {
    return _remoteDS.getSelectionData();
  }

  @override
  Future<Map<String, dynamic>> generateTryOn({
    required String garmentId,
    required bool useUserPhoto,
  }) {
    return _remoteDS.generateTryOn(garmentId: garmentId, useUserPhoto: useUserPhoto);
  }
}
