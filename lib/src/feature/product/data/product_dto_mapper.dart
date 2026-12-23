import 'package:sartoria/src/feature/product/model/product_dto.dart';

String formatCurrencySymbol(String? currency) {
  return switch (currency?.toUpperCase()) {
    'KZT' => '₸',
    'USD' => r'$',
    'EUR' => '€',
    'RUB' => '₽',
    null || '' => '₸',
    final other => other,
  };
}

int resolveColorHex(String colorName) {
  final normalized = colorName.trim().toLowerCase();
  if (normalized.contains('чёрн') || normalized.contains('черн') || normalized.contains('black')) {
    return 0xFF1A1A1A;
  }
  if (normalized.contains('беж') || normalized.contains('beige') || normalized.contains('песоч')) {
    return 0xFFD6C7B2;
  }
  if (normalized.contains('молоч') || normalized.contains('бел') || normalized.contains('cream')) {
    return 0xFFEAE3D5;
  }
  if (normalized.contains('графит') || normalized.contains('graphite')) {
    return 0xFF3E3E42;
  }
  if (normalized.contains('сер') || normalized.contains('grey') || normalized.contains('gray')) {
    return 0xFF8E8E93;
  }
  if (normalized.contains('шоколад') ||
      normalized.contains('коричн') ||
      normalized.contains('brown')) {
    return 0xFF4A3728;
  }
  if (normalized.contains('син') || normalized.contains('navy') || normalized.contains('blue')) {
    return 0xFF2C3E50;
  }
  if (normalized.contains('зел') || normalized.contains('олив') || normalized.contains('green')) {
    return 0xFF4F5D48;
  }
  if (normalized.contains('борд') || normalized.contains('красн') || normalized.contains('red')) {
    return 0xFF7A2E2E;
  }
  return 0xFF8B6B52;
}

Map<String, dynamic> productCardMapFromDto(ProductDTO dto) {
  final firstMedia = (dto.media ?? const []).isNotEmpty ? dto.media!.first : null;
  final imageUrl = firstMedia?.url ?? firstMedia?.thumbnailUrl ?? '';
  final price = dto.price ?? 0;
  final salePrice = dto.salePrice;
  final hasSale = salePrice != null && salePrice > 0 && price > salePrice;
  final discountPercent = hasSale ? (((price - salePrice) / price) * 100).round() : null;

  return {
    'id': dto.slug ?? '${dto.id ?? ''}',
    'numeric_id': dto.id,
    'slug': dto.slug ?? '',
    'sku': dto.sku ?? '',
    'title': dto.name ?? '',
    'price': hasSale ? salePrice : price,
    'original_price': hasSale ? price : null,
    'sale_price': hasSale ? salePrice : null,
    'discount_percent': discountPercent,
    'currency': formatCurrencySymbol(dto.currency),
    'image_url': imageUrl,
    'category_slug': dto.category?.slug ?? '',
    'category_name': dto.category?.name ?? '',
    'is_favorite': false,
  };
}

Map<String, dynamic> productDetailMapFromDto(
  ProductDTO dto, {
  List<ProductDTO> wearWith = const [],
  InfoPageDTO? deliveryPage,
}) {
  final mediaUrls = (dto.media ?? const [])
      .map((m) => m.url ?? m.thumbnailUrl ?? '')
      .where((url) => url.isNotEmpty)
      .toList();

  final variants = dto.variants ?? const <ProductVariantDTO>[];

  final seenColors = <String, Map<String, dynamic>>{};
  for (final v in variants) {
    final name = (v.color ?? '').trim();
    if (name.isEmpty) continue;
    final key = name.toLowerCase();
    seenColors.putIfAbsent(key, () => {'id': key, 'name': name, 'hex': resolveColorHex(name)});
  }

  final sizeAvailability = <String, bool>{};
  final sizeVariantIds = <String, int?>{};
  for (final v in variants) {
    final label = (v.size ?? '').trim();
    if (label.isEmpty) continue;
    final available = v.available == true;
    sizeAvailability[label] = (sizeAvailability[label] ?? false) || available;
    if (available || !sizeVariantIds.containsKey(label)) {
      sizeVariantIds[label] = v.id;
    }
  }

  const sizeOrder = ['XXS', 'XS', 'S', 'M', 'L', 'XL', 'XXL'];
  final sortedSizeKeys = sizeAvailability.keys.toList()
    ..sort((a, b) {
      final idxA = sizeOrder.indexOf(a.toUpperCase());
      final idxB = sizeOrder.indexOf(b.toUpperCase());
      if (idxA != -1 && idxB != -1) return idxA.compareTo(idxB);
      if (idxA != -1) return -1;
      if (idxB != -1) return 1;
      return a.compareTo(b);
    });

  final sizes = sortedSizeKeys
      .map(
        (label) => {
          'label': label,
          'in_stock': sizeAvailability[label] == true,
          'variant_id': sizeVariantIds[label],
        },
      )
      .toList();

  final rawVariants = variants
      .map(
        (v) => {
          'id': v.id,
          'size': v.size ?? '',
          'color': v.color ?? '',
          'available': v.available == true,
        },
      )
      .toList();

  final price = dto.price ?? 0;
  final salePrice = dto.salePrice;
  final effectivePrice = (salePrice != null && salePrice > 0) ? salePrice : price;
  final currency = formatCurrencySymbol(dto.currency);

  return {
    'id': dto.slug ?? '${dto.id ?? ''}',
    'numeric_id': dto.id,
    'slug': dto.slug ?? '',
    'collection_label': dto.category?.name ?? '',
    'sku': dto.sku != null && dto.sku!.isNotEmpty ? 'Арт. ${dto.sku}' : '',
    'title': dto.name ?? '',
    'short_title': dto.name ?? '',
    'price': effectivePrice,
    'original_price': salePrice != null && salePrice > 0 && price > salePrice ? price : null,
    'currency': currency,
    'images': mediaUrls,
    'colors': seenColors.values.toList(),
    'sizes': sizes,
    'variants': rawVariants,
    'delivery_eta': 'Доставка 1–3 дня',
    'description': dto.description ?? '',
    'composition': dto.composition ?? '',
    'care': dto.care ?? '',
    'model_info': '',
    'delivery_details': deliveryPage?.body ?? '',
    'return_details': '',
    'wear_with': wearWith
        .where((item) => item.slug != dto.slug)
        .take(4)
        .map(productCardMapFromDto)
        .toList(),
  };
}
