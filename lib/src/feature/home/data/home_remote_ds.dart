import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/home/data/home_mock_data.dart';

abstract interface class IHomeRemoteDS {
  Future<Map<String, dynamic>> getHomeData({String category = 'women'});

  Future<Map<String, dynamic>> getSearchData({String category = 'women'});

  Future<List<Map<String, dynamic>>> searchProducts({
    required String query,
    String category = 'women',
  });

  Future<Map<String, dynamic>> getSaleData({String filter = 'all'});

  Future<Map<String, dynamic>> getPhotoshootDetail(String shootId);

  Future<Map<String, dynamic>> getVideoDetail(String videoId);

  Future<Map<String, dynamic>> getLookbookData({String tab = 'all'});
}

final class HomeRemoteDSImpl implements IHomeRemoteDS {
  const HomeRemoteDSImpl({required this._restClient});

  // ignore: unused_field
  final IRestClient _restClient;

  @override
  Future<Map<String, dynamic>> getHomeData({String category = 'women'}) async {
    // TODO: Replace mock response with `_restClient.get('/api/home', queryParams: {'category': category})`.
    return homeMockDataByCategory[category] ?? homeMockDataByCategory['women']!;
  }

  @override
  Future<Map<String, dynamic>> getSearchData({String category = 'women'}) async {
    // TODO: Replace mock response with `_restClient.get('/api/search/suggestions', queryParams: {'category': category})`.
    return homeSearchMockDataByCategory[category] ?? homeSearchMockDataByCategory['women']!;
  }

  @override
  Future<List<Map<String, dynamic>>> searchProducts({
    required String query,
    String category = 'women',
  }) async {
    // TODO: Replace mock response with `_restClient.get('/api/search', queryParams: {'q': query, 'category': category})`.
    final normalized = query.trim().toLowerCase();
    final source = homeMockDataByCategory[category] ?? homeMockDataByCategory['women']!;
    final items = (source['new_arrivals'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>();

    if (normalized.isEmpty) return items.toList();
    return items
        .where((item) => '${item['title'] ?? ''}'.toLowerCase().contains(normalized))
        .toList();
  }

  @override
  Future<Map<String, dynamic>> getSaleData({String filter = 'all'}) async {
    // TODO: Replace mock response with `_restClient.get('/api/sale', queryParams: {'filter': filter})`.
    final allProducts = (homeSaleMockData['products'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>();

    final filteredProducts = switch (filter) {
      'discount_20' => allProducts.where((p) => p['discount_percent'] == 20).toList(),
      'discount_30' => allProducts.where((p) => p['discount_percent'] == 30).toList(),
      'last_sizes' => allProducts.where((p) => p['is_last_size'] == true).toList(),
      _ => allProducts.toList(),
    };

    return {
      'filters': homeSaleMockData['filters'],
      'banner': homeSaleMockData['banner'],
      'products': filteredProducts,
    };
  }

  @override
  Future<Map<String, dynamic>> getPhotoshootDetail(String shootId) async {
    // TODO: Replace mock response with `_restClient.get('/api/photoshoots/$shootId')`.
    return homePhotoshootMockDataById[shootId] ?? homePhotoshootMockDataById['shoot_women_2']!;
  }

  @override
  Future<Map<String, dynamic>> getVideoDetail(String videoId) async {
    // TODO: Replace mock response with `_restClient.get('/api/videos/$videoId')`.
    return homeVideoMockDataById[videoId] ?? homeVideoMockDataById['video_shoot_1']!;
  }

  @override
  Future<Map<String, dynamic>> getLookbookData({String tab = 'all'}) async {
    // TODO: Replace mock response with `_restClient.get('/api/lookbook', queryParams: {'tab': tab})`.
    final allLooks = (homeLookbookMockData['looks'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>();
    final filtered = tab == 'all'
        ? allLooks.toList()
        : allLooks.where((look) => look['category'] == tab).toList();

    return {
      'tabs': homeLookbookMockData['tabs'],
      'title': homeLookbookMockData['title'],
      'subtitle': homeLookbookMockData['subtitle'],
      'looks': filtered,
    };
  }
}
