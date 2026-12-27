// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthResponseDTO {

 String? get token; String? get tokenType; UserDTO? get customer;
/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResponseDTOCopyWith<AuthResponseDTO> get copyWith => _$AuthResponseDTOCopyWithImpl<AuthResponseDTO>(this as AuthResponseDTO, _$identity);

  /// Serializes this AuthResponseDTO to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResponseDTO&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.customer, customer) || other.customer == customer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,customer);

@override
String toString() {
  return 'AuthResponseDTO(token: $token, tokenType: $tokenType, customer: $customer)';
}


}

/// @nodoc
abstract mixin class $AuthResponseDTOCopyWith<$Res>  {
  factory $AuthResponseDTOCopyWith(AuthResponseDTO value, $Res Function(AuthResponseDTO) _then) = _$AuthResponseDTOCopyWithImpl;
@useResult
$Res call({
 String? token, String? tokenType, UserDTO? customer
});


$UserDTOCopyWith<$Res>? get customer;

}
/// @nodoc
class _$AuthResponseDTOCopyWithImpl<$Res>
    implements $AuthResponseDTOCopyWith<$Res> {
  _$AuthResponseDTOCopyWithImpl(this._self, this._then);

  final AuthResponseDTO _self;
  final $Res Function(AuthResponseDTO) _then;

/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? tokenType = freezed,Object? customer = freezed,}) {
  return _then(_self.copyWith(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,tokenType: freezed == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as UserDTO?,
  ));
}
/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDTOCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $UserDTOCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthResponseDTO].
extension AuthResponseDTOPatterns on AuthResponseDTO {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResponseDTO value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResponseDTO() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResponseDTO value)  $default,){
final _that = this;
switch (_that) {
case _AuthResponseDTO():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResponseDTO value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResponseDTO() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? token,  String? tokenType,  UserDTO? customer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResponseDTO() when $default != null:
return $default(_that.token,_that.tokenType,_that.customer);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? token,  String? tokenType,  UserDTO? customer)  $default,) {final _that = this;
switch (_that) {
case _AuthResponseDTO():
return $default(_that.token,_that.tokenType,_that.customer);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? token,  String? tokenType,  UserDTO? customer)?  $default,) {final _that = this;
switch (_that) {
case _AuthResponseDTO() when $default != null:
return $default(_that.token,_that.tokenType,_that.customer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthResponseDTO implements AuthResponseDTO {
  const _AuthResponseDTO({this.token, this.tokenType, this.customer});
  factory _AuthResponseDTO.fromJson(Map<String, dynamic> json) => _$AuthResponseDTOFromJson(json);

@override final  String? token;
@override final  String? tokenType;
@override final  UserDTO? customer;

/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResponseDTOCopyWith<_AuthResponseDTO> get copyWith => __$AuthResponseDTOCopyWithImpl<_AuthResponseDTO>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthResponseDTOToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResponseDTO&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.customer, customer) || other.customer == customer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,customer);

@override
String toString() {
  return 'AuthResponseDTO(token: $token, tokenType: $tokenType, customer: $customer)';
}


}

/// @nodoc
abstract mixin class _$AuthResponseDTOCopyWith<$Res> implements $AuthResponseDTOCopyWith<$Res> {
  factory _$AuthResponseDTOCopyWith(_AuthResponseDTO value, $Res Function(_AuthResponseDTO) _then) = __$AuthResponseDTOCopyWithImpl;
@override @useResult
$Res call({
 String? token, String? tokenType, UserDTO? customer
});


@override $UserDTOCopyWith<$Res>? get customer;

}
/// @nodoc
class __$AuthResponseDTOCopyWithImpl<$Res>
    implements _$AuthResponseDTOCopyWith<$Res> {
  __$AuthResponseDTOCopyWithImpl(this._self, this._then);

  final _AuthResponseDTO _self;
  final $Res Function(_AuthResponseDTO) _then;

/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? tokenType = freezed,Object? customer = freezed,}) {
  return _then(_AuthResponseDTO(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,tokenType: freezed == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as UserDTO?,
  ));
}

/// Create a copy of AuthResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDTOCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $UserDTOCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// @nodoc
mixin _$PhoneCodeResponseDTO {

 int? get resendIn; int? get codeLength; String? get phone;
/// Create a copy of PhoneCodeResponseDTO
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneCodeResponseDTOCopyWith<PhoneCodeResponseDTO> get copyWith => _$PhoneCodeResponseDTOCopyWithImpl<PhoneCodeResponseDTO>(this as PhoneCodeResponseDTO, _$identity);

  /// Serializes this PhoneCodeResponseDTO to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneCodeResponseDTO&&(identical(other.resendIn, resendIn) || other.resendIn == resendIn)&&(identical(other.codeLength, codeLength) || other.codeLength == codeLength)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resendIn,codeLength,phone);

@override
String toString() {
  return 'PhoneCodeResponseDTO(resendIn: $resendIn, codeLength: $codeLength, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $PhoneCodeResponseDTOCopyWith<$Res>  {
  factory $PhoneCodeResponseDTOCopyWith(PhoneCodeResponseDTO value, $Res Function(PhoneCodeResponseDTO) _then) = _$PhoneCodeResponseDTOCopyWithImpl;
@useResult
$Res call({
 int? resendIn, int? codeLength, String? phone
});




}
/// @nodoc
class _$PhoneCodeResponseDTOCopyWithImpl<$Res>
    implements $PhoneCodeResponseDTOCopyWith<$Res> {
  _$PhoneCodeResponseDTOCopyWithImpl(this._self, this._then);

  final PhoneCodeResponseDTO _self;
  final $Res Function(PhoneCodeResponseDTO) _then;

/// Create a copy of PhoneCodeResponseDTO
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resendIn = freezed,Object? codeLength = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
resendIn: freezed == resendIn ? _self.resendIn : resendIn // ignore: cast_nullable_to_non_nullable
as int?,codeLength: freezed == codeLength ? _self.codeLength : codeLength // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhoneCodeResponseDTO].
extension PhoneCodeResponseDTOPatterns on PhoneCodeResponseDTO {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhoneCodeResponseDTO value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhoneCodeResponseDTO value)  $default,){
final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhoneCodeResponseDTO value)?  $default,){
final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? resendIn,  int? codeLength,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO() when $default != null:
return $default(_that.resendIn,_that.codeLength,_that.phone);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? resendIn,  int? codeLength,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO():
return $default(_that.resendIn,_that.codeLength,_that.phone);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? resendIn,  int? codeLength,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _PhoneCodeResponseDTO() when $default != null:
return $default(_that.resendIn,_that.codeLength,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhoneCodeResponseDTO implements PhoneCodeResponseDTO {
  const _PhoneCodeResponseDTO({this.resendIn, this.codeLength, this.phone});
  factory _PhoneCodeResponseDTO.fromJson(Map<String, dynamic> json) => _$PhoneCodeResponseDTOFromJson(json);

@override final  int? resendIn;
@override final  int? codeLength;
@override final  String? phone;

/// Create a copy of PhoneCodeResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneCodeResponseDTOCopyWith<_PhoneCodeResponseDTO> get copyWith => __$PhoneCodeResponseDTOCopyWithImpl<_PhoneCodeResponseDTO>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhoneCodeResponseDTOToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneCodeResponseDTO&&(identical(other.resendIn, resendIn) || other.resendIn == resendIn)&&(identical(other.codeLength, codeLength) || other.codeLength == codeLength)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resendIn,codeLength,phone);

@override
String toString() {
  return 'PhoneCodeResponseDTO(resendIn: $resendIn, codeLength: $codeLength, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$PhoneCodeResponseDTOCopyWith<$Res> implements $PhoneCodeResponseDTOCopyWith<$Res> {
  factory _$PhoneCodeResponseDTOCopyWith(_PhoneCodeResponseDTO value, $Res Function(_PhoneCodeResponseDTO) _then) = __$PhoneCodeResponseDTOCopyWithImpl;
@override @useResult
$Res call({
 int? resendIn, int? codeLength, String? phone
});




}
/// @nodoc
class __$PhoneCodeResponseDTOCopyWithImpl<$Res>
    implements _$PhoneCodeResponseDTOCopyWith<$Res> {
  __$PhoneCodeResponseDTOCopyWithImpl(this._self, this._then);

  final _PhoneCodeResponseDTO _self;
  final $Res Function(_PhoneCodeResponseDTO) _then;

/// Create a copy of PhoneCodeResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resendIn = freezed,Object? codeLength = freezed,Object? phone = freezed,}) {
  return _then(_PhoneCodeResponseDTO(
resendIn: freezed == resendIn ? _self.resendIn : resendIn // ignore: cast_nullable_to_non_nullable
as int?,codeLength: freezed == codeLength ? _self.codeLength : codeLength // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PhoneVerifyResponseDTO {

 bool? get registered; String? get token; String? get tokenType; UserDTO? get customer; String? get registrationToken; int? get expiresIn;
/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneVerifyResponseDTOCopyWith<PhoneVerifyResponseDTO> get copyWith => _$PhoneVerifyResponseDTOCopyWithImpl<PhoneVerifyResponseDTO>(this as PhoneVerifyResponseDTO, _$identity);

  /// Serializes this PhoneVerifyResponseDTO to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneVerifyResponseDTO&&(identical(other.registered, registered) || other.registered == registered)&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.registrationToken, registrationToken) || other.registrationToken == registrationToken)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,registered,token,tokenType,customer,registrationToken,expiresIn);

@override
String toString() {
  return 'PhoneVerifyResponseDTO(registered: $registered, token: $token, tokenType: $tokenType, customer: $customer, registrationToken: $registrationToken, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class $PhoneVerifyResponseDTOCopyWith<$Res>  {
  factory $PhoneVerifyResponseDTOCopyWith(PhoneVerifyResponseDTO value, $Res Function(PhoneVerifyResponseDTO) _then) = _$PhoneVerifyResponseDTOCopyWithImpl;
@useResult
$Res call({
 bool? registered, String? token, String? tokenType, UserDTO? customer, String? registrationToken, int? expiresIn
});


$UserDTOCopyWith<$Res>? get customer;

}
/// @nodoc
class _$PhoneVerifyResponseDTOCopyWithImpl<$Res>
    implements $PhoneVerifyResponseDTOCopyWith<$Res> {
  _$PhoneVerifyResponseDTOCopyWithImpl(this._self, this._then);

  final PhoneVerifyResponseDTO _self;
  final $Res Function(PhoneVerifyResponseDTO) _then;

/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? registered = freezed,Object? token = freezed,Object? tokenType = freezed,Object? customer = freezed,Object? registrationToken = freezed,Object? expiresIn = freezed,}) {
  return _then(_self.copyWith(
registered: freezed == registered ? _self.registered : registered // ignore: cast_nullable_to_non_nullable
as bool?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,tokenType: freezed == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as UserDTO?,registrationToken: freezed == registrationToken ? _self.registrationToken : registrationToken // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDTOCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $UserDTOCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhoneVerifyResponseDTO].
extension PhoneVerifyResponseDTOPatterns on PhoneVerifyResponseDTO {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhoneVerifyResponseDTO value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhoneVerifyResponseDTO value)  $default,){
final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhoneVerifyResponseDTO value)?  $default,){
final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? registered,  String? token,  String? tokenType,  UserDTO? customer,  String? registrationToken,  int? expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO() when $default != null:
return $default(_that.registered,_that.token,_that.tokenType,_that.customer,_that.registrationToken,_that.expiresIn);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? registered,  String? token,  String? tokenType,  UserDTO? customer,  String? registrationToken,  int? expiresIn)  $default,) {final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO():
return $default(_that.registered,_that.token,_that.tokenType,_that.customer,_that.registrationToken,_that.expiresIn);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? registered,  String? token,  String? tokenType,  UserDTO? customer,  String? registrationToken,  int? expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _PhoneVerifyResponseDTO() when $default != null:
return $default(_that.registered,_that.token,_that.tokenType,_that.customer,_that.registrationToken,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhoneVerifyResponseDTO implements PhoneVerifyResponseDTO {
  const _PhoneVerifyResponseDTO({this.registered, this.token, this.tokenType, this.customer, this.registrationToken, this.expiresIn});
  factory _PhoneVerifyResponseDTO.fromJson(Map<String, dynamic> json) => _$PhoneVerifyResponseDTOFromJson(json);

@override final  bool? registered;
@override final  String? token;
@override final  String? tokenType;
@override final  UserDTO? customer;
@override final  String? registrationToken;
@override final  int? expiresIn;

/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneVerifyResponseDTOCopyWith<_PhoneVerifyResponseDTO> get copyWith => __$PhoneVerifyResponseDTOCopyWithImpl<_PhoneVerifyResponseDTO>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhoneVerifyResponseDTOToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneVerifyResponseDTO&&(identical(other.registered, registered) || other.registered == registered)&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.registrationToken, registrationToken) || other.registrationToken == registrationToken)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,registered,token,tokenType,customer,registrationToken,expiresIn);

@override
String toString() {
  return 'PhoneVerifyResponseDTO(registered: $registered, token: $token, tokenType: $tokenType, customer: $customer, registrationToken: $registrationToken, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$PhoneVerifyResponseDTOCopyWith<$Res> implements $PhoneVerifyResponseDTOCopyWith<$Res> {
  factory _$PhoneVerifyResponseDTOCopyWith(_PhoneVerifyResponseDTO value, $Res Function(_PhoneVerifyResponseDTO) _then) = __$PhoneVerifyResponseDTOCopyWithImpl;
@override @useResult
$Res call({
 bool? registered, String? token, String? tokenType, UserDTO? customer, String? registrationToken, int? expiresIn
});


@override $UserDTOCopyWith<$Res>? get customer;

}
/// @nodoc
class __$PhoneVerifyResponseDTOCopyWithImpl<$Res>
    implements _$PhoneVerifyResponseDTOCopyWith<$Res> {
  __$PhoneVerifyResponseDTOCopyWithImpl(this._self, this._then);

  final _PhoneVerifyResponseDTO _self;
  final $Res Function(_PhoneVerifyResponseDTO) _then;

/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? registered = freezed,Object? token = freezed,Object? tokenType = freezed,Object? customer = freezed,Object? registrationToken = freezed,Object? expiresIn = freezed,}) {
  return _then(_PhoneVerifyResponseDTO(
registered: freezed == registered ? _self.registered : registered // ignore: cast_nullable_to_non_nullable
as bool?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,tokenType: freezed == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as UserDTO?,registrationToken: freezed == registrationToken ? _self.registrationToken : registrationToken // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of PhoneVerifyResponseDTO
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDTOCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $UserDTOCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
