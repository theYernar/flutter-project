import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_dto.freezed.dart';
part 'order_dto.g.dart';

@freezed
sealed class CreateOrderItemDTO with _$CreateOrderItemDTO {
  const factory CreateOrderItemDTO({required int variantId, required int quantity}) =
      _CreateOrderItemDTO;

  factory CreateOrderItemDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderItemDTOFromJson(json);
}

@freezed
sealed class CreateOrderRequestDTO with _$CreateOrderRequestDTO {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory CreateOrderRequestDTO({
    required String idempotencyKey,
    required String name,
    required String phone,
    String? email,
    required String address,
    String? comment,
    required List<CreateOrderItemDTO> items,
  }) = _CreateOrderRequestDTO;

  factory CreateOrderRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderRequestDTOFromJson(json);
}

@freezed
sealed class OrderResponseDTO with _$OrderResponseDTO {
  const factory OrderResponseDTO({
    int? id,
    String? reference,
    String? number,
    String? orderNumber,
    String? status,
    String? statusLabel,
    num? total,
    String? currency,
    String? address,
    String? createdAt,
  }) = _OrderResponseDTO;

  factory OrderResponseDTO.fromJson(Map<String, dynamic> json) => _$OrderResponseDTOFromJson(json);
}
