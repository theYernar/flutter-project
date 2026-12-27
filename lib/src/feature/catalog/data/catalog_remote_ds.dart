import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class ICatalogRemoteDS {
  Future<List<AudienceDTO>> getAudiences();

  Future<List<CategoryDTO>> getCategories();

  Future<CatalogFiltersDTO> getFilters();

  Future<PaginatedProductsDTO> getProducts({
    int page = 1,
    String? audience,
    String? category,
    String? query,
    String? size,
    String? color,
    int? minPrice,
    int? maxPrice,
    bool? saleOnly,
    String? sort,
  });

  Future<PaginatedEditorialsDTO> getEditorials({int page = 1});
}

final class CatalogRemoteDSImpl implements ICatalogRemoteDS {
  const CatalogRemoteDSImpl({required this._restClient});

  final IRestClient _restClient;

  @override
  Future<List<AudienceDTO>> getAudiences() async {
    final response = await _restClient.get('/api/v1/audiences');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(AudienceDTO.fromJson).toList();
  }

  @override
  Future<List<CategoryDTO>> getCategories() async {
    final response = await _restClient.get('/api/v1/categories');
    final list = response['data'] as List<dynamic>? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(CategoryDTO.fromJson).toList();
  }

  @override
  Future<CatalogFiltersDTO> getFilters() async {
    final response = await _restClient.get('/api/v1/filters');
    return CatalogFiltersDTO.fromJson(response);
  }

  @override
  Future<PaginatedProductsDTO> getProducts({
    int page = 1,
    String? audience,
    String? category,
    String? query,
    String? size,
    String? color,
    int? minPrice,
    int? maxPrice,
    bool? saleOnly,
    String? sort,
  }) async {
    final queryParams = <String, Object?>{
      'page': page,
      if (audience != null && audience.isNotEmpty) 'audience': audience,
      if (category != null && category.isNotEmpty) 'category': category,
      if (query != null && query.isNotEmpty) 'q': query,
      if (size != null && size.isNotEmpty) 'size': size,
      if (color != null && color.isNotEmpty) 'color': color,
      'min_price': ?minPrice,
      'max_price': ?maxPrice,
      if (saleOnly == true) 'sale': 1,
      if (sort != null && sort.isNotEmpty && sort != 'recommended') 'sort': sort,
    };

    final response = await _restClient.get(
      '/api/v1/products',
      queryParams: queryParams,
      returnFullData: true,
    );
    return PaginatedProductsDTO.fromJson(response);
  }

  @override
  Future<PaginatedEditorialsDTO> getEditorials({int page = 1}) async {
    final response = await _restClient.get(
      '/api/v1/editorials',
      queryParams: {'page': page},
      returnFullData: true,
    );
    return PaginatedEditorialsDTO.fromJson(response);
  }
}
