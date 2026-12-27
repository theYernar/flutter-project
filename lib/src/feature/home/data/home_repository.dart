import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/data/home_remote_ds.dart';
import 'package:sartoria/src/feature/home/model/banner_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

abstract interface class IHomeRepository {
  Future<List<AudienceDTO>> getAudiences();

  Future<PaginatedEditorialsDTO> getEditorials({int page = 1});

  Future<EditorialDTO> getEditorialBySlug(String slug);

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

final class HomeRepositoryImpl implements IHomeRepository {
  const HomeRepositoryImpl({required this._remoteDS});

  final IHomeRemoteDS _remoteDS;

  @override
  Future<List<AudienceDTO>> getAudiences() => _remoteDS.getAudiences();

  @override
  Future<PaginatedEditorialsDTO> getEditorials({int page = 1}) =>
      _remoteDS.getEditorials(page: page);

  @override
  Future<EditorialDTO> getEditorialBySlug(String slug) => _remoteDS.getEditorialBySlug(slug);

  @override
  Future<Map<String, dynamic>> getHomeData({String category = 'women'}) async {
    final effectiveAudience = category == 'sale' ? null : category;

    final results = await Future.wait<Object>([
      _remoteDS.getBanners(),
      _remoteDS.getAudiences(),
      _remoteDS.getCategories(),
      _remoteDS.getProducts(audience: effectiveAudience, sort: 'newest'),
      _remoteDS.getEditorials(),
    ]);

    final banners = results[0] as List<BannerDTO>;
    final audiences = results[1] as List<AudienceDTO>;
    final categories = results[2] as List<CategoryDTO>;
    final products = (results[3] as PaginatedProductsDTO).data ?? const <ProductDTO>[];
    final editorials = (results[4] as PaginatedEditorialsDTO).data ?? const <EditorialDTO>[];

    final navCategories = <Map<String, dynamic>>[
      for (final a in audiences) {'id': a.slug ?? '${a.id ?? ''}', 'label': a.name ?? ''},
      {'id': 'sale', 'label': 'Sale'},
    ];

    final heroTagCategories = categories
        .where((c) => c.parentId == null && c.slug != 'new')
        .take(3)
        .toList();
    final heroTags = heroTagCategories.map((c) => c.name ?? '').where((n) => n.isNotEmpty).toList();
    final tagSlugMap = <String, String>{
      for (final c in heroTagCategories)
        if ((c.name ?? '').isNotEmpty && (c.slug ?? '').isNotEmpty) c.name!: c.slug!,
    };

    final resolvedTags = heroTags.isNotEmpty ? heroTags : const ['Платья', 'Жакеты', 'Трикотаж'];

    final heroSlides = <Map<String, dynamic>>[
      if (banners.isNotEmpty)
        for (var i = 0; i < banners.length; i++)
          {
            'type': 'collection',
            'id': '${banners[i].id ?? i}',
            'season': banners[i].eyebrow ?? '',
            'title': banners[i].title ?? '',
            'description': banners[i].description ?? '',
            'image_url': (banners[i].imageUrl ?? '').isNotEmpty
                ? banners[i].imageUrl!
                : Assets.images.png.modelWomen.path,
            if (i == 0) 'tags': resolvedTags,
            if (i == 0) 'tag_slugs': tagSlugMap,
          }
      else
        {
          'type': 'collection',
          'season': 'Осень — Зима 2026',
          'title': 'Новая коллекция',
          'image_url': Assets.images.png.modelWomen.path,
          'tags': resolvedTags,
          'tag_slugs': tagSlugMap,
        },
      for (final editorial in editorials)
        {
          'type': editorial.kind == 'lookbook'
              ? 'lookbook'
              : (editorial.videoUrl != null && editorial.videoUrl!.isNotEmpty
                    ? 'video'
                    : 'photoshoot'),
          'id': editorial.slug ?? '',
          'season': editorial.excerpt ?? 'Фотосессия',
          'title': editorial.title ?? '',
          'image_url': editorial.coverUrl ?? Assets.images.png.modelWomen.path,
          'cta': editorial.kind == 'lookbook' ? 'Смотреть образы' : 'Смотреть съёмку',
        },
    ];

    final photoshoots = editorials
        .map(
          (e) => {
            'id': e.slug ?? '',
            'slug': e.slug ?? '',
            'title': e.title ?? '',
            'subtitle': e.excerpt ?? '',
            'image_url': e.coverUrl ?? '',
          },
        )
        .toList();

    final newArrivals = products.map(productCardMapFromDto).toList();

    return {
      'categories': navCategories,
      'hero': {...heroSlides.first, 'slides': heroSlides},
      'photoshoots': photoshoots,
      'new_arrivals': newArrivals,
    };
  }

  @override
  Future<Map<String, dynamic>> getSearchData({String category = 'women'}) async {
    final results = await Future.wait<Object>([
      _remoteDS.getAudiences(),
      _remoteDS.getProducts(audience: category, sort: 'newest'),
    ]);

    final audiences = results[0] as List<AudienceDTO>;
    final products = (results[1] as PaginatedProductsDTO).data ?? const <ProductDTO>[];

    return {
      'categories': audiences
          .map((a) => {'id': a.slug ?? '${a.id ?? ''}', 'label': a.name ?? ''})
          .toList(),
      'recent_queries': const ['платье', 'жакет', 'джемпер'],
      'recently_viewed': products.map(productCardMapFromDto).toList(),
    };
  }

  @override
  Future<List<Map<String, dynamic>>> searchProducts({
    required String query,
    String category = 'women',
  }) async {
    final paginated = await _remoteDS.getProducts(
      query: query.trim().isEmpty ? null : query.trim(),
      audience: category.isEmpty ? null : category,
    );
    return (paginated.data ?? const <ProductDTO>[]).map(productCardMapFromDto).toList();
  }

  @override
  Future<Map<String, dynamic>> getSaleData({String filter = 'all'}) async {
    final discountParam = switch (filter) {
      'discount_20' => '20',
      'discount_30' => '30',
      'last' => 'last',
      _ => null,
    };

    final results = await Future.wait<Object>([
      _remoteDS.getSaleProducts(discount: discountParam),
      _remoteDS.getEditorials(),
    ]);

    final products = (results[0] as PaginatedProductsDTO).data ?? const <ProductDTO>[];
    final editorials = (results[1] as PaginatedEditorialsDTO).data ?? const <EditorialDTO>[];
    final mappedProducts = products.map(productCardMapFromDto).toList();

    final leadEditorial = editorials.isNotEmpty ? editorials.first : null;

    return {
      'filters': const [
        {'id': 'all', 'label': 'Все'},
        {'id': 'discount_20', 'label': '−20%'},
        {'id': 'discount_30', 'label': '−30%'},
        {'id': 'last', 'label': 'Последний размер'},
      ],
      'banner': {
        'badge': 'Только в приложении',
        'title': 'Сезонный Sale',
        'image_url': leadEditorial?.coverUrl ?? '',
      },
      'products': mappedProducts,
    };
  }

  @override
  Future<Map<String, dynamic>> getPhotoshootDetail(String shootId) async {
    final editorial = await _remoteDS.getEditorialBySlug(shootId);
    final gallery = editorial.gallery ?? const <EditorialGalleryItemDTO>[];
    final products = editorial.products ?? const <ProductDTO>[];
    final hasVideo = editorial.videoUrl != null && editorial.videoUrl!.isNotEmpty;

    final metaParts = <String>[
      if (gallery.isNotEmpty) '${gallery.length} кадров',
      if (hasVideo) '1 видео',
    ];

    return {
      'id': editorial.slug ?? shootId,
      'eyebrow': editorial.kind == 'lookbook' ? 'Лукбук' : 'Фотосессия',
      'title': editorial.title ?? '',
      'meta': metaParts.join(' · '),
      'description': editorial.body ?? editorial.excerpt ?? '',
      'cover_image_url': editorial.coverUrl ?? '',
      'video_id': hasVideo ? (editorial.slug ?? shootId) : '',
      'video_preview_url': hasVideo ? editorial.coverUrl : null,
      'video_url': editorial.videoUrl,
      'frames': gallery
          .asMap()
          .entries
          .map(
            (entry) => {
              'id': 'frame_${entry.key}',
              'image_url': entry.value.url ?? entry.value.thumbnailUrl ?? '',
            },
          )
          .toList(),
      'products': products.map(productCardMapFromDto).toList(),
    };
  }

  @override
  Future<Map<String, dynamic>> getVideoDetail(String videoId) async {
    final editorial = await _remoteDS.getEditorialBySlug(videoId);
    final products = editorial.products ?? const <ProductDTO>[];

    return {
      'id': editorial.slug ?? videoId,
      'title': editorial.title ?? '',
      'caption': editorial.excerpt ?? '',
      'duration_seconds': 8,
      'likes_count': 0,
      'is_liked': false,
      'poster_url': editorial.coverUrl ?? '',
      'video_url': editorial.videoUrl ?? '',
      'products': products.map(productCardMapFromDto).toList(),
    };
  }

  @override
  Future<Map<String, dynamic>> getLookbookData({String tab = 'all'}) async {
    final paginated = await _remoteDS.getEditorials();
    final editorials = paginated.data ?? const <EditorialDTO>[];

    final filtered = switch (tab) {
      'photoshoot' => editorials.where((e) => e.kind == 'photoshoot').toList(),
      'lookbook' => editorials.where((e) => e.kind == 'lookbook').toList(),
      _ => editorials,
    };

    final looks = <Map<String, dynamic>>[];
    for (final editorial in filtered) {
      looks.add({
        'id': editorial.slug ?? '',
        'slug': editorial.slug ?? '',
        'category': editorial.kind ?? 'photoshoot',
        'title': editorial.title ?? '',
        'items_summary': editorial.excerpt ?? '',
        'price': 0,
        'currency': '₸',
        'image_url': editorial.coverUrl ?? '',
      });
    }

    return {
      'tabs': const [
        {'id': 'all', 'label': 'Все образы'},
        {'id': 'photoshoot', 'label': 'Фотосессии'},
        {'id': 'lookbook', 'label': 'Лукбуки'},
      ],
      'title': 'Подборки и съёмки',
      'subtitle':
          'Собрали готовые сочетания из новой коллекции — открывайте съёмку или примерьте образ с ИИ.',
      'looks': looks,
    };
  }
}
