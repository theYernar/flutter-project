import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_dto.freezed.dart';
part 'account_dto.g.dart';

@freezed
sealed class AccountAddressDTO with _$AccountAddressDTO {
  const factory AccountAddressDTO({
    int? id,
    String? label,
    String? address,
    bool? isDefault,
    String? createdAt,
    String? updatedAt,
  }) = _AccountAddressDTO;

  factory AccountAddressDTO.fromJson(Map<String, dynamic> json) =>
      _$AccountAddressDTOFromJson(json);
}

@freezed
sealed class AccountNotificationTopicDTO with _$AccountNotificationTopicDTO {
  const factory AccountNotificationTopicDTO({
    String? key,
    String? title,
    String? hint,
    bool? enabled,
  }) = _AccountNotificationTopicDTO;

  factory AccountNotificationTopicDTO.fromJson(Map<String, dynamic> json) =>
      _$AccountNotificationTopicDTOFromJson(json);
}
