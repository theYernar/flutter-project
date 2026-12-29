import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/feature/cart/model/order_dto.dart';

part 'account_order_dto.freezed.dart';
part 'account_order_dto.g.dart';

String? _stringFromDynamic(Object? value) => value?.toString();

@freezed
sealed class PaginatedAccountOrdersDTO with _$PaginatedAccountOrdersDTO {
  const factory PaginatedAccountOrdersDTO({
    int? currentPage,
    int? lastPage,
    int? perPage,
    int? total,
    String? nextPageUrl,
    List<AccountOrderDTO>? data,
  }) = _PaginatedAccountOrdersDTO;

  factory PaginatedAccountOrdersDTO.fromJson(Map<String, dynamic> json) =>
      _$PaginatedAccountOrdersDTOFromJson(json);
}

@freezed
sealed class AccountOrderDTO with _$AccountOrderDTO {
  const factory AccountOrderDTO({
    int? id,
    String? reference,
    // ignore: invalid_annotation_target
    @JsonKey(fromJson: _stringFromDynamic) String? orderNumber,
    // ignore: invalid_annotation_target
    @JsonKey(fromJson: _stringFromDynamic) String? number,
    String? status,
    String? statusLabel,
    bool? finished,
    num? total,
    num? deliveryFee,
    String? currency,
    String? name,
    String? phone,
    String? email,
    String? address,
    String? comment,
    OrderRecipientDTO? recipient,
    bool? canCancel,
    bool? canReturn,
    String? returnUntil,
    String? createdAt,
    String? updatedAt,
    List<AccountOrderItemDTO>? items,
    List<AccountOrderStatusStepDTO>? history,
    List<AccountOrderStatusStepDTO>? timeline,
    List<AccountOrderStatusStepDTO>? statusHistory,
  }) = _AccountOrderDTO;

  factory AccountOrderDTO.fromJson(Map<String, dynamic> json) => _$AccountOrderDTOFromJson(json);
}

@freezed
sealed class AccountOrderItemDTO with _$AccountOrderItemDTO {
  const factory AccountOrderItemDTO({
    int? id,
    int? variantId,
    String? productSlug,
    String? name,
    String? title,
    String? sku,
    String? size,
    String? color,
    num? price,
    int? quantity,
    num? total,
    String? currency,
    String? imageUrl,
    int? returnableQuantity,
    bool? canReview,
    int? rating,
  }) = _AccountOrderItemDTO;

  factory AccountOrderItemDTO.fromJson(Map<String, dynamic> json) =>
      _$AccountOrderItemDTOFromJson(json);
}

@freezed
sealed class AccountOrderStatusStepDTO with _$AccountOrderStatusStepDTO {
  const factory AccountOrderStatusStepDTO({
    String? status,
    String? label,
    String? title,
    String? subtitle,
    String? state,
    String? at,
    String? createdAt,
  }) = _AccountOrderStatusStepDTO;

  factory AccountOrderStatusStepDTO.fromJson(Map<String, dynamic> json) =>
      _$AccountOrderStatusStepDTOFromJson(json);
}
