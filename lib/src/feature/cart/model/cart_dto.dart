import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_dto.freezed.dart';
part 'cart_dto.g.dart';

@freezed
sealed class CartItemDTO with _$CartItemDTO {
  const factory CartItemDTO({
    int? variantId,
    String? productSlug,
    String? name,
    String? sku,
    String? size,
    String? color,
    num? price,
    num? salePrice,
    int? quantity,
    int? maxQuantity,
    bool? available,
    String? imageUrl,
  }) = _CartItemDTO;

  factory CartItemDTO.fromJson(Map<String, dynamic> json) => _$CartItemDTOFromJson(json);
}

@freezed
sealed class CartResponseDTO with _$CartResponseDTO {
  const factory CartResponseDTO({
    List<CartItemDTO>? items,
    int? count,
    num? total,
    String? currency,
  }) = _CartResponseDTO;

  factory CartResponseDTO.fromJson(Map<String, dynamic> json) => _$CartResponseDTOFromJson(json);
}
