import 'package:sartoria/src/feature/favorite/data/favorite_remote_ds.dart';

abstract interface class IFavoriteRepository {
  Future<Map<String, dynamic>> getFavorites();
}

final class FavoriteRepositoryImpl implements IFavoriteRepository {
  const FavoriteRepositoryImpl({required this._remoteDS});

  final IFavoriteRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getFavorites() {
    return _remoteDS.getFavorites();
  }
}
