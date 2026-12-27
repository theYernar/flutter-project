import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IFavoriteRemoteDS {
  Future<List<ProductDTO>> getAccountFavorites();

  Future<void> addFavorite(String slug);

  Future<void> removeFavorite(String slug);

  Future<List<EditorialDTO>> getAccountLooks();

  Future<void> addLook(String slug);

  Future<void> removeLook(String slug);
}

final class FavoriteRemoteDSImpl implements IFavoriteRemoteDS {
  const FavoriteRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<List<ProductDTO>> getAccountFavorites() async {
    try {
      final response = await _restClient.get('/api/v1/account/favorites');
      final list = response['data'] as List<dynamic>? ?? const [];
      return list.whereType<Map<String, dynamic>>().map(ProductDTO.fromJson).toList();
    } on Object catch (error) {
      if (isNotFoundError(error)) return const [];
      rethrow;
    }
  }

  @override
  Future<void> addFavorite(String slug) async {
    await _restClient.put('/api/v1/account/favorites/$slug', body: const <String, Object?>{});
  }

  @override
  Future<void> removeFavorite(String slug) async {
    await _restClient.delete('/api/v1/account/favorites/$slug');
  }

  @override
  Future<List<EditorialDTO>> getAccountLooks() async {
    try {
      final response = await _restClient.get('/api/v1/account/looks');
      final list = response['data'] as List<dynamic>? ?? const [];
      return list.whereType<Map<String, dynamic>>().map(EditorialDTO.fromJson).toList();
    } on Object catch (error) {
      if (isNotFoundError(error)) return const [];
      rethrow;
    }
  }

  @override
  Future<void> addLook(String slug) async {
    await _restClient.put('/api/v1/account/looks/$slug', body: const <String, Object?>{});
  }

  @override
  Future<void> removeLook(String slug) async {
    await _restClient.delete('/api/v1/account/looks/$slug');
  }
}
