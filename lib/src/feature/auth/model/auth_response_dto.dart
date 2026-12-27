import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/feature/auth/model/user_dto.dart';

part 'auth_response_dto.freezed.dart';
part 'auth_response_dto.g.dart';

@freezed
sealed class AuthResponseDTO with _$AuthResponseDTO {
  const factory AuthResponseDTO({String? token, String? tokenType, UserDTO? customer}) =
      _AuthResponseDTO;

  factory AuthResponseDTO.fromJson(Map<String, dynamic> json) => _$AuthResponseDTOFromJson(json);
}

@freezed
sealed class PhoneCodeResponseDTO with _$PhoneCodeResponseDTO {
  const factory PhoneCodeResponseDTO({int? resendIn, int? codeLength, String? phone}) =
      _PhoneCodeResponseDTO;

  factory PhoneCodeResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$PhoneCodeResponseDTOFromJson(json);
}

@freezed
sealed class PhoneVerifyResponseDTO with _$PhoneVerifyResponseDTO {
  const factory PhoneVerifyResponseDTO({
    bool? registered,
    String? token,
    String? tokenType,
    UserDTO? customer,
    String? registrationToken,
    int? expiresIn,
  }) = _PhoneVerifyResponseDTO;

  factory PhoneVerifyResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$PhoneVerifyResponseDTOFromJson(json);
}
