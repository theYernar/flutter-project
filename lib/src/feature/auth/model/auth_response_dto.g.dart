// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthResponseDTO _$AuthResponseDTOFromJson(Map<String, dynamic> json) => _AuthResponseDTO(
  token: json['token'] as String?,
  tokenType: json['token_type'] as String?,
  customer: json['customer'] == null
      ? null
      : UserDTO.fromJson(json['customer'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuthResponseDTOToJson(_AuthResponseDTO instance) => <String, dynamic>{
  'token': ?instance.token,
  'token_type': ?instance.tokenType,
  'customer': ?instance.customer,
};

_PhoneCodeResponseDTO _$PhoneCodeResponseDTOFromJson(Map<String, dynamic> json) =>
    _PhoneCodeResponseDTO(
      resendIn: (json['resend_in'] as num?)?.toInt(),
      codeLength: (json['code_length'] as num?)?.toInt(),
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$PhoneCodeResponseDTOToJson(_PhoneCodeResponseDTO instance) =>
    <String, dynamic>{
      'resend_in': ?instance.resendIn,
      'code_length': ?instance.codeLength,
      'phone': ?instance.phone,
    };

_PhoneVerifyResponseDTO _$PhoneVerifyResponseDTOFromJson(Map<String, dynamic> json) =>
    _PhoneVerifyResponseDTO(
      registered: json['registered'] as bool?,
      token: json['token'] as String?,
      tokenType: json['token_type'] as String?,
      customer: json['customer'] == null
          ? null
          : UserDTO.fromJson(json['customer'] as Map<String, dynamic>),
      registrationToken: json['registration_token'] as String?,
      expiresIn: (json['expires_in'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PhoneVerifyResponseDTOToJson(_PhoneVerifyResponseDTO instance) =>
    <String, dynamic>{
      'registered': ?instance.registered,
      'token': ?instance.token,
      'token_type': ?instance.tokenType,
      'customer': ?instance.customer,
      'registration_token': ?instance.registrationToken,
      'expires_in': ?instance.expiresIn,
    };
