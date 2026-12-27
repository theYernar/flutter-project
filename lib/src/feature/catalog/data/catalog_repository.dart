import 'package:sartoria/src/feature/catalog/data/catalog_remote_ds.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class ICatalogRepository {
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

  Future<Map<String, dynamic>> getCatalogData({String section = 'women'});

  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
    Map<String, dynamic>? filters,
  });
}

final class CatalogRepositoryImpl implements ICatalogRepository {
  const CatalogRepositoryImpl({required this._remoteDS});

  final ICatalogRemoteDS _remoteDS;

  @override
  Future<List<AudienceDTO>> getAudiences() => _remoteDS.getAudiences();

  @override
  Future<List<CategoryDTO>> getCategories() => _remoteDS.getCategories();

  @override
  Future<CatalogFiltersDTO> getFilters() => _remoteDS.getFilters();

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
  }) => _remoteDS.getProducts(
    page: page,
    audience: audience,
    category: category,
    query: query,
    size: size,
    color: color,
    minPrice: minPrice,
    maxPrice: maxPrice,
    saleOnly: saleOnly,
    sort: sort,
  );

  @override
  Future<Map<String, dynamic>> getCatalogData({String section = 'women'}) async {
    final results = await Future.wait<Object>([
      _remoteDS.getAudiences(),
      _remoteDS.getCategories(),
      _remoteDS.getEditorials(),
    ]);

    final audiences = results[0] as List<AudienceDTO>;
    final categories = results[1] as List<CategoryDTO>;
    final editorials = (results[2] as PaginatedEditorialsDTO).data ?? const <EditorialDTO>[];

    final tabs = audiences
        .map((a) => {'id': a.slug ?? '${a.id ?? ''}', 'label': a.name ?? ''})
        .toList();

    final topLevelCategories = categories.where((c) => c.parentId == null).toList();
    final mappedCategories = <Map<String, dynamic>>[
      for (final c in topLevelCategories) {'id': c.slug ?? '${c.id ?? ''}', 'title': c.name ?? ''},
      {'id': 'sale', 'title': 'Sale', 'trailing_text': 'до −30%', 'is_accent': true},
    ];

    final leadEditorial = editorials.isNotEmpty ? editorials.first : null;

    return {
      'tabs': tabs,
      'banner': {
        'slug': leadEditorial?.slug ?? '',
        'season': leadEditorial?.excerpt ?? 'Осень — Зима 2026',
        'title': leadEditorial?.title ?? 'Новая коллекция',
        'image_url': leadEditorial?.coverUrl ?? '',
      },
      'categories': mappedCategories,
    };
  }

  @override
  Future<Map<String, dynamic>> getCategoryProducts({
    required String categoryId,
    String section = 'women',
    String subFilter = 'all',
    Map<String, dynamic>? filters,
  }) async {
    final isNewCategory = categoryId == 'new';
    final effectiveCategory = isNewCategory ? null : (subFilter != 'all' ? subFilter : categoryId);
    final effectiveAudience = section == 'sale' ? null : section;

    final sizes = (filters?['sizes'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
    final colors = (filters?['colors'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
    final sort = filters?['sort'] as String? ?? (isNewCategory ? 'newest' : null);
    final minPrice = filters?['min_price'] as int?;
    final maxPrice = filters?['max_price'] as int?;

    final results = await Future.wait<Object>([
      _remoteDS.getCategories(),
      _remoteDS.getProducts(
        audience: effectiveAudience,
        category: effectiveCategory,
        size: sizes.isNotEmpty ? sizes.first : null,
        color: colors.isNotEmpty ? _mapFilterColorToBackend(colors.first) : null,
        minPrice: minPrice,
        maxPrice: maxPrice,
        sort: sort,
      ),
      _remoteDS.getEditorials(),
      _fetchFiltersSafely(),
    ]);

    final allCategories = results[0] as List<CategoryDTO>;
    final paginated = results[1] as PaginatedProductsDTO;
    final editorials = (results[2] as PaginatedEditorialsDTO).data ?? const <EditorialDTO>[];
    final availableFilters = results[3] as CatalogFiltersDTO;

    final currentCategory = allCategories.where((c) => c.slug == categoryId).firstOrNull;
    final childCategories = currentCategory?.id != null
        ? allCategories.where((c) => c.parentId == currentCategory!.id).toList()
        : const <CategoryDTO>[];

    final subFilters = <Map<String, dynamic>>[
      {'id': 'all', 'label': 'Все'},
      for (final child in childCategories)
        {'id': child.slug ?? '${child.id ?? ''}', 'label': child.name ?? ''},
    ];

    final products = (paginated.data ?? const <ProductDTO>[]).map(productCardMapFromDto).toList();

    final leadEditorial = editorials.isNotEmpty ? editorials.first : null;
    final editorialBanner = subFilter == 'all' && leadEditorial != null
        ? {
            'id': leadEditorial.slug ?? '',
            'eyebrow': leadEditorial.kind == 'lookbook' ? 'Лукбук' : 'Фотосессия',
            'title': leadEditorial.title ?? '',
            'image_url': leadEditorial.coverUrl ?? '',
          }
        : null;

    return {
      'total_count': paginated.total ?? products.length,
      'sub_filters': subFilters,
      'editorial_banner': editorialBanner,
      'available_filters': {
        'sizes': availableFilters.sizes ?? const <String>[],
        'colors': availableFilters.colors ?? const <String>[],
      },
      'products': products,
    };
  }

  Future<CatalogFiltersDTO> _fetchFiltersSafely() async {
    try {
      return await _remoteDS.getFilters();
    } on Object {
      return const CatalogFiltersDTO();
    }
  }

  String _mapFilterColorToBackend(String colorId) {
    return switch (colorId) {
      'grey' => 'Серый',
      'graphite' => 'Графит',
      'chocolate' => 'Шоколад',
      'milk' => 'Бежевый',
      'black' => 'Черный',
      _ => colorId,
    };
  }
}
