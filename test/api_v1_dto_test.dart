import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/rest_client/rest_client.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/core/utils/extensions/string_extension.dart';
import 'package:sartoria/src/feature/auth/model/app_settings_dto.dart';
import 'package:sartoria/src/feature/auth/model/auth_response_dto.dart';
import 'package:sartoria/src/feature/cart/model/cart_dto.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';
import 'package:sartoria/src/feature/catalog/model/catalog_dto.dart';
import 'package:sartoria/src/feature/home/model/banner_dto.dart';
import 'package:sartoria/src/feature/home/model/editorial_dto.dart';
import 'package:sartoria/src/feature/product/data/product_dto_mapper.dart';
import 'package:sartoria/src/feature/product/model/product_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_order_dto.dart';
import 'package:sartoria/src/feature/profile/model/account_return_dto.dart';
import 'package:sartoria/src/feature/profile/model/club_dto.dart';

void main() {
  group('ELEMENTO API v1 DTOs', () {
    test('parses AudienceDTO, CategoryDTO, CatalogFiltersDTO, and BannerDTO', () {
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

      final filters = CatalogFiltersDTO.fromJson({
        'sizes': ['XS', 'S', 'M', 'L'],
        'colors': ['Бежевый', 'Черный'],
      });
      expect(filters.sizes, ['XS', 'S', 'M', 'L']);
      expect(filters.colors, ['Бежевый', 'Черный']);

      final banner = BannerDTO.fromJson({
        'id': 1,
        'eyebrow': 'Новая коллекция',
        'title': 'Весна 2026',
        'description': 'Лёгкие силуэты',
        'image_url': 'http://89.35.124.191:8081/storage/banners/1.webp',
      });
      expect(banner.eyebrow, 'Новая коллекция');
      expect(banner.imageUrl, endsWith('1.webp'));
    });

    test('parses AppSettingsDTO, AuthResponseDTO, and PhoneVerifyResponseDTO', () {
      final settings = AppSettingsDTO.fromJson({
        'sign_in': {'sms': false, 'password': true},
        'contact_phone': '+7 701 000 00 00',
        'boutique_address': 'Алматы, пр. Достык, 97',
        'whatsapp_url': 'https://wa.me/77010000000',
        'telegram_url': 'https://t.me/elemento78',
        'return_days': 14,
        'return_reasons': [
          {'key': 'size', 'value': 'size', 'label': 'Не подошёл размер'},
        ],
        'return_handovers': [
          {'key': 'courier', 'value': 'courier', 'label': 'Курьер'},
        ],
        'pages': {
          'delivery': 'demo-delivery',
          'size-guide': {'slug': 'size-guide'},
          'terms': null,
        },
      });
      expect(settings.signIn?.sms, isFalse);
      expect(settings.signIn?.password, isTrue);
      expect(settings.returnDays, 14);
      expect(settings.boutiqueAddress, 'Алматы, пр. Достык, 97');
      expect(settings.hasStylistContacts, isTrue);
      expect(settings.hasContactPhone, isTrue);
      expect(settings.returnReasons?.first.key, 'size');
      expect(settings.returnHandovers?.first.key, 'courier');
      expect(settings.pageSlug('delivery'), 'demo-delivery');
      expect(settings.pageSlug('size-guide'), 'size-guide');
      expect(settings.pageSlug('terms'), isNull);

      final verify = PhoneVerifyResponseDTO.fromJson({
        'registered': false,
        'registration_token': 'reg_tok_123',
      });
      expect(verify.registered, isFalse);
      expect(verify.registrationToken, 'reg_tok_123');

      final auth = AuthResponseDTO.fromJson({
        'token': '6HJyw09m',
        'token_type': 'Bearer',
        'customer': {
          'id': 1,
          'name': 'Алия',
          'last_name': null,
          'phone': '+77011234567',
          'email': null,
          'gender': null,
          'birth_date': '1996-05-14',
          'has_password': true,
        },
      });
      expect(auth.token, '6HJyw09m');
      expect(auth.customer?.birthDate, '1996-05-14');
      expect(auth.customer?.hasPassword, isTrue);
    });

    test('parses CartResponseDTO, AccountOrderDTO, AccountReturnDTO, and ClubDTO', () {
      final cart = CartResponseDTO.fromJson({
        'items': [
          {
            'variant_id': 3,
            'product_slug': 'demo-dress-midi',
            'name': 'Платье миди',
            'sku': 'DEMO-DRESS-001',
            'size': 'L',
            'color': 'Бежевый',
            'price': 54900,
            'sale_price': null,
            'quantity': 2,
            'max_quantity': 5,
            'available': true,
            'image_url': 'https://example.com/b.webp',
          },
        ],
        'count': 2,
        'total': 109800,
        'currency': 'KZT',
      });
      expect(cart.count, 2);
      expect(cart.items?.first.variantId, 3);
      expect(cart.items?.first.maxQuantity, 5);
      expect(cart.items?.first.available, isTrue);

      final orderJson = {
        'number': 4,
        'reference': '0db75c17-2589-452a-94ff-61ff3810bd22',
        'status': 'completed',
        'status_label': 'Доставлен',
        'finished': true,
        'total': 68900,
        'currency': 'KZT',
        'can_cancel': false,
        'can_return': true,
        'return_until': '2026-05-26T18:00:00Z',
        'recipient': {
          'name': 'Алия',
          'phone': '+77077573407',
          'email': null,
          'address': 'Алматы, ТРЦ Esentai Mall',
          'comment': null,
        },
        'history': const <Map<String, dynamic>>[],
        'items': [
          {
            'id': 10,
            'variant_id': 3,
            'product_slug': 'demo-jacket',
            'name': 'Жакет-платье',
            'size': 'M',
            'color': 'Шоколад',
            'quantity': 1,
            'returnable_quantity': 1,
            'can_review': true,
            'rating': null,
          },
        ],
      };
      final orderResponse = OrderResponseDTO.fromJson(orderJson);
      expect(orderResponse.number, '4');
      expect(orderResponse.reference, '0db75c17-2589-452a-94ff-61ff3810bd22');
      expect(orderResponse.recipient?.address, 'Алматы, ТРЦ Esentai Mall');

      final order = AccountOrderDTO.fromJson(orderJson);
      expect(order.number, '4');
      expect(order.reference, '0db75c17-2589-452a-94ff-61ff3810bd22');
      expect(order.recipient?.name, 'Алия');
      expect(order.canReturn, isTrue);
      expect(order.items?.first.id, 10);
      expect(order.items?.first.canReview, isTrue);

      final ret = AccountReturnDTO.fromJson({
        'reference': 'RET-101',
        'status': 'checking',
        'status_label': 'Проверяем вещь',
        'refund_amount': 68900,
      });
      expect(ret.statusLabel, 'Проверяем вещь');

      final club = ClubDTO.fromJson({
        'balance': 12450,
        'purchases': 185000,
        'level': {'name': 'Gold', 'min_total': 100000, 'cashback_percent': 7},
        'next_level': {'name': 'Platinum', 'min_total': null, 'cashback_percent': 10},
        'remaining': 45000,
        'progress': 72,
      });
      expect(club.balance, 12450);
      expect(club.nextLevel?.minTotal, isNull);
      expect(club.progress, 72);
    });

    test('extracts 422 validation errors, 429 Retry-After, and formats dates/phones', () {
      const validationError = CustomBackendException(
        message: 'The phone field must be a valid phone number.',
        cause: {
          'message': 'The phone field must be a valid phone number.',
          'errors': {
            'phone': ['Введите корректный номер телефона.'],
            'media': ['Не удалось прочитать фото.'],
          },
        },
        statusCode: 422,
      );

      expect(errorMessageOf(validationError), 'Введите корректный номер телефона.');
      final fields = fieldErrorsOf(validationError);
      expect(fields['phone'], 'Введите корректный номер телефона.');
      expect(fields['media'], 'Не удалось прочитать фото.');

      const rateLimitError = CustomBackendException(
        message: 'Too Many Requests',
        cause: {'retry_after': 45},
        statusCode: 429,
      );
      expect(retryAfterSecondsOf(rateLimitError), 45);

      expect('+7 701 123 45 67'.toApiPhone(), '+77011234567');
      expect('87011234567'.toApiPhone(), '+77011234567');
      expect('14.05.1996'.toIsoBirthDate(), '1996-05-14');
      expect('1996-05-14'.fromIsoBirthDate(), '14.05.1996');
      expect('2026-05-12T20:30:00Z'.formatAsAlmatyDateTime(), '13 мая, 01:30');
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
