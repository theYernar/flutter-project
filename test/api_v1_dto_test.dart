import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';

void main() {
  group('ELEMENTO API v1 DTOs', () {
    test('parses AudienceDTO and CategoryDTO', () {
      final audience = AudienceDTO.fromJson({'id': 1, 'name': 'Женщины', 'slug': 'women'});
      expect(audience.id, 1);
      expect(audience.slug, 'women');

      final category = CategoryDTO.fromJson({
        'id': 5,
        'parent_id': null,
        'name': 'Платья',
        'slug': 'demo-dresses',
        'description': null,
      });
      expect(category.id, 5);
      expect(category.parentId, isNull);
      expect(category.slug, 'demo-dresses');
    });

    test('parses PaginatedProductsDTO and ProductDTO with variants', () {
      final paginated = PaginatedProductsDTO.fromJson({
        'current_page': 1,
        'last_page': 1,
        'per_page': 24,
        'total': 1,
        'next_page_url': null,
        'data': [
          {
            'id': 2,
            'name': 'Демо · Платье миди',
            'slug': 'demo-dress-midi',
            'sku': 'DEMO-DRESS-001',
            'price': 54900,
            'sale_price': null,
            'currency': 'KZT',
            'category': {'id': 5, 'name': 'Платья', 'slug': 'demo-dresses'},
            'audiences': [
              {'id': 1, 'name': 'Женщины', 'slug': 'women'},
            ],
            'media': [
              {
                'type': 'image',
                'url': 'http://89.35.124.191:8081/storage/products/img.webp',
                'thumbnail_url': 'http://89.35.124.191:8081/storage/products/img-small.webp',
              },
            ],
            'description': 'Демонстрационный товар.',
            'variants': [
              {'id': 1, 'size': 'S', 'color': 'Бежевый', 'available': false},
              {'id': 13, 'size': 'M', 'color': 'Черный', 'available': true},
            ],
          },
        ],
      });

      expect(paginated.total, 1);
      expect(paginated.data, hasLength(1));

      final product = paginated.data!.first;
      expect(product.slug, 'demo-dress-midi');
      expect(product.media?.first.thumbnailUrl, endsWith('-small.webp'));
      expect(product.variants?.last.available, isTrue);

      final detailMap = productDetailMapFromDto(product);
      expect(detailMap['currency'], '₸');
      expect((detailMap['colors'] as List).length, 2);
      expect((detailMap['sizes'] as List).length, 2);
    });

    test('parses EditorialDTO and InfoPageDTO', () {
      final editorial = EditorialDTO.fromJson({
        'title': 'Демо · Новая коллекция',
        'slug': 'demo-collection',
        'kind': 'photoshoot',
        'excerpt': 'Пример материала',
        'body': null,
        'video_url': null,
        'cover_url': 'http://89.35.124.191:8081/storage/editorials/cover.webp',
        'gallery': [
          {
            'url': 'http://89.35.124.191:8081/storage/editorials/g1.webp',
            'thumbnail_url': 'http://89.35.124.191:8081/storage/editorials/g1-small.webp',
          },
        ],
        'products': const <Map<String, dynamic>>[],
      });

      expect(editorial.slug, 'demo-collection');
      expect(editorial.gallery?.first.thumbnailUrl, endsWith('g1-small.webp'));

      final page = InfoPageDTO.fromJson({
        'title': 'Таблица размеров',
        'slug': 'size-guide',
        'body': 'Добавьте актуальную таблицу размеров.',
      });
      expect(page.slug, 'size-guide');
      expect(page.body, isNotEmpty);
    });

    test('serializes CreateOrderRequestDTO in snake_case', () {
      const request = CreateOrderRequestDTO(
        idempotencyKey: '8cb9c4a2-b22a-4cd8-9533-8983370a8746',
        name: 'Тестовый покупатель',
        phone: '+77010000000',
        address: 'Алматы, тестовый адрес',
        items: [CreateOrderItemDTO(variantId: 13, quantity: 1)],
      );

      final json = request.toJson();
      expect(json['idempotency_key'], '8cb9c4a2-b22a-4cd8-9533-8983370a8746');
      expect(json.containsKey('email'), isFalse);
      final items = json['items'] as List<dynamic>;
      expect((items.first as Map<String, dynamic>)['variant_id'], 13);
    });
  });
}
