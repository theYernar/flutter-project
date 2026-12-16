import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_mock_data.dart';

abstract interface class IFavoriteRemoteDS {
  Future<Map<String, dynamic>> getFavorites();
}

final class FavoriteRemoteDSImpl implements IFavoriteRemoteDS {
  const FavoriteRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getFavorites() async {
    // TODO: Replace mock response with `_restClient.get('/api/favorites')`.
    return favoriteMockData;
  }
}
