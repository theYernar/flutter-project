import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/feature/profile/model/account_order_dto.dart';

part 'account_return_dto.freezed.dart';
part 'account_return_dto.g.dart';

@freezed
sealed class AccountReturnDTO with _$AccountReturnDTO {
  const factory AccountReturnDTO({
    int? id,
    String? reference,
    String? orderReference,
    String? status,
    String? statusLabel,
    String? reason,
    String? reasonLabel,
    String? handover,
    String? handoverLabel,
    num? total,
    num? refundAmount,
    String? currency,
    String? createdAt,
    List<AccountOrderItemDTO>? items,
  }) = _AccountReturnDTO;

  factory AccountReturnDTO.fromJson(Map<String, dynamic> json) => _$AccountReturnDTOFromJson(json);
}

@freezed
sealed class CreateReturnItemDTO with _$CreateReturnItemDTO {
  const factory CreateReturnItemDTO({required int itemId, required int quantity}) =
      _CreateReturnItemDTO;

  factory CreateReturnItemDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateReturnItemDTOFromJson(json);
}

@freezed
sealed class CreateReturnRequestDTO with _$CreateReturnRequestDTO {
  const factory CreateReturnRequestDTO({
    required List<CreateReturnItemDTO> items,
    required String reason,
    required String handover,
  }) = _CreateReturnRequestDTO;

  factory CreateReturnRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateReturnRequestDTOFromJson(json);
}
