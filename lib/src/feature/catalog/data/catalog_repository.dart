import 'package:sartoria/src/feature/catalog/data/catalog_remote_ds.dart';

abstract interface class ICatalogRepository {
  Future<Map<String, dynamic>> getCatalogData({String section = 'women'});

  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
  });
}

final class CatalogRepositoryImpl implements ICatalogRepository {
  const CatalogRepositoryImpl({required this._remoteDS});

  final ICatalogRemoteDS _remoteDS;

  @override
  Future<Map<String, dynamic>> getCatalogData({String section = 'women'}) {
    return _remoteDS.getCatalogData(section: section);
  }

  @override
  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
  }) {
    return _remoteDS.getCategoryProducts(
      categoryId: categoryId,
      section: section,
      subFilter: subFilter,
    );
  }
}
