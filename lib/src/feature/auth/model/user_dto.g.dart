// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDTO _$UserDTOFromJson(Map<String, dynamic> json) => _UserDTO(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  lastName: json['last_name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  gender: json['gender'] as String?,
  birthDate: json['birth_date'] as String?,
  hasPassword: json['has_password'] as bool?,
  role: json['role'] as String?,
  avatarPath: json['avatar_path'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$UserDTOToJson(_UserDTO instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'last_name': ?instance.lastName,
  'phone': ?instance.phone,
  'email': ?instance.email,
  'gender': ?instance.gender,
  'birth_date': ?instance.birthDate,
  'has_password': ?instance.hasPassword,
  'role': ?instance.role,
  'avatar_path': ?instance.avatarPath,
  'created_at': ?instance.createdAt,
  'updated_at': ?instance.updatedAt,
};
