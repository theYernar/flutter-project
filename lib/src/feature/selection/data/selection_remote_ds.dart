import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/selection/data/selection_mock_data.dart';

abstract interface class ISelectionRemoteDS {
  Future<Map<String, dynamic>> getSelectionData();

  Future<Map<String, dynamic>> generateTryOn({
    required String garmentId,
    required bool useUserPhoto,
  });
}

final class SelectionRemoteDSImpl implements ISelectionRemoteDS {
  const SelectionRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getSelectionData() async {
    // TODO: Replace mock response with `_restClient.get('/api/selection')`.
    return selectionMockData;
  }

  @override
  Future<Map<String, dynamic>> generateTryOn({
    required String garmentId,
    required bool useUserPhoto,
  }) async {
    // TODO: Replace mock delay with `_restClient.post('/api/selection/try-on', body: ...)`.
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return {'garment_id': garmentId, 'use_user_photo': useUserPhoto, 'status': 'ready'};
  }
}
