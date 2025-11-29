// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_success_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthSuccessResponse _$AuthSuccessResponseFromJson(Map<String, dynamic> json) {
  return _AuthSuccessResponse.fromJson(json);
}

/// @nodoc
mixin _$AuthSuccessResponse {
  Account get user => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String? get refreshToken => throw _privateConstructorUsedError;
  String? get registeredSource => throw _privateConstructorUsedError;
  bool get isProfileExist => throw _privateConstructorUsedError;
  bool get isDetailsExists => throw _privateConstructorUsedError;

  /// Serializes this AuthSuccessResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthSuccessResponseCopyWith<AuthSuccessResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthSuccessResponseCopyWith<$Res> {
  factory $AuthSuccessResponseCopyWith(
          AuthSuccessResponse value, $Res Function(AuthSuccessResponse) then) =
      _$AuthSuccessResponseCopyWithImpl<$Res, AuthSuccessResponse>;
  @useResult
  $Res call(
      {Account user,
      String? message,
      String token,
      String? refreshToken,
      String? registeredSource,
      bool isProfileExist,
      bool isDetailsExists});

  $AccountCopyWith<$Res> get user;
}

/// @nodoc
class _$AuthSuccessResponseCopyWithImpl<$Res, $Val extends AuthSuccessResponse>
    implements $AuthSuccessResponseCopyWith<$Res> {
  _$AuthSuccessResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? message = freezed,
    Object? token = null,
    Object? refreshToken = freezed,
    Object? registeredSource = freezed,
    Object? isProfileExist = null,
    Object? isDetailsExists = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as Account,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      registeredSource: freezed == registeredSource
          ? _value.registeredSource
          : registeredSource // ignore: cast_nullable_to_non_nullable
              as String?,
      isProfileExist: null == isProfileExist
          ? _value.isProfileExist
          : isProfileExist // ignore: cast_nullable_to_non_nullable
              as bool,
      isDetailsExists: null == isDetailsExists
          ? _value.isDetailsExists
          : isDetailsExists // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res> get user {
    return $AccountCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthSuccessResponseImplCopyWith<$Res>
    implements $AuthSuccessResponseCopyWith<$Res> {
  factory _$$AuthSuccessResponseImplCopyWith(_$AuthSuccessResponseImpl value,
          $Res Function(_$AuthSuccessResponseImpl) then) =
      __$$AuthSuccessResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Account user,
      String? message,
      String token,
      String? refreshToken,
      String? registeredSource,
      bool isProfileExist,
      bool isDetailsExists});

  @override
  $AccountCopyWith<$Res> get user;
}

/// @nodoc
class __$$AuthSuccessResponseImplCopyWithImpl<$Res>
    extends _$AuthSuccessResponseCopyWithImpl<$Res, _$AuthSuccessResponseImpl>
    implements _$$AuthSuccessResponseImplCopyWith<$Res> {
  __$$AuthSuccessResponseImplCopyWithImpl(_$AuthSuccessResponseImpl _value,
      $Res Function(_$AuthSuccessResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? message = freezed,
    Object? token = null,
    Object? refreshToken = freezed,
    Object? registeredSource = freezed,
    Object? isProfileExist = null,
    Object? isDetailsExists = null,
  }) {
    return _then(_$AuthSuccessResponseImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as Account,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      registeredSource: freezed == registeredSource
          ? _value.registeredSource
          : registeredSource // ignore: cast_nullable_to_non_nullable
              as String?,
      isProfileExist: null == isProfileExist
          ? _value.isProfileExist
          : isProfileExist // ignore: cast_nullable_to_non_nullable
              as bool,
      isDetailsExists: null == isDetailsExists
          ? _value.isDetailsExists
          : isDetailsExists // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthSuccessResponseImpl implements _AuthSuccessResponse {
  _$AuthSuccessResponseImpl(
      {required this.user,
      this.message,
      required this.token,
      this.refreshToken,
      this.registeredSource,
      this.isProfileExist = false,
      this.isDetailsExists = false});

  factory _$AuthSuccessResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthSuccessResponseImplFromJson(json);

  @override
  final Account user;
  @override
  final String? message;
  @override
  final String token;
  @override
  final String? refreshToken;
  @override
  final String? registeredSource;
  @override
  @JsonKey()
  final bool isProfileExist;
  @override
  @JsonKey()
  final bool isDetailsExists;

  @override
  String toString() {
    return 'AuthSuccessResponse(user: $user, message: $message, token: $token, refreshToken: $refreshToken, registeredSource: $registeredSource, isProfileExist: $isProfileExist, isDetailsExists: $isDetailsExists)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSuccessResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.registeredSource, registeredSource) ||
                other.registeredSource == registeredSource) &&
            (identical(other.isProfileExist, isProfileExist) ||
                other.isProfileExist == isProfileExist) &&
            (identical(other.isDetailsExists, isDetailsExists) ||
                other.isDetailsExists == isDetailsExists));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, message, token,
      refreshToken, registeredSource, isProfileExist, isDetailsExists);

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSuccessResponseImplCopyWith<_$AuthSuccessResponseImpl> get copyWith =>
      __$$AuthSuccessResponseImplCopyWithImpl<_$AuthSuccessResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthSuccessResponseImplToJson(
      this,
    );
  }
}

abstract class _AuthSuccessResponse implements AuthSuccessResponse {
  factory _AuthSuccessResponse(
      {required final Account user,
      final String? message,
      required final String token,
      final String? refreshToken,
      final String? registeredSource,
      final bool isProfileExist,
      final bool isDetailsExists}) = _$AuthSuccessResponseImpl;

  factory _AuthSuccessResponse.fromJson(Map<String, dynamic> json) =
      _$AuthSuccessResponseImpl.fromJson;

  @override
  Account get user;
  @override
  String? get message;
  @override
  String get token;
  @override
  String? get refreshToken;
  @override
  String? get registeredSource;
  @override
  bool get isProfileExist;
  @override
  bool get isDetailsExists;

  /// Create a copy of AuthSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthSuccessResponseImplCopyWith<_$AuthSuccessResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
