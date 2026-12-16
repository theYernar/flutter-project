import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_mock_data.dart';

abstract interface class ICatalogRemoteDS {
  Future<Map<String, dynamic>> getCatalogData({String section = 'women'});

  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
  });
}

final class CatalogRemoteDSImpl implements ICatalogRemoteDS {
  const CatalogRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getCatalogData({String section = 'women'}) async {
    // TODO: Replace mock response with `_restClient.get('/api/catalog', queryParams: {'section': section})`.
    return catalogMockDataBySection[section] ?? catalogMockDataBySection['women']!;
  }

  @override
  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
  }) async {
    // TODO: Replace mock response with `_restClient.get('/api/catalog/$categoryId/products', queryParams: {'section': section, 'filter': subFilter})`.
    final source =
        catalogCategoryMockDataById[categoryId] ?? catalogCategoryMockDataById['dresses']!;
    final allProducts = (source['products'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>();

    final filtered = subFilter == 'all'
        ? allProducts.toList()
        : allProducts.where((item) => item['sub_filter'] == subFilter).toList();

    return {
      'total_count': subFilter == 'all'
          ? (source['total_count'] ?? filtered.length)
          : filtered.length,
      'sub_filters': source['sub_filters'],
      'editorial_banner': subFilter == 'all' ? source['editorial_banner'] : null,
      'products': filtered,
    };
  }
}
