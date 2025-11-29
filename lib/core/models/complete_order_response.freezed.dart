// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_order_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompleteOrderResponse _$CompleteOrderResponseFromJson(
    Map<String, dynamic> json) {
  return _CompleteOrderResponse.fromJson(json);
}

/// @nodoc
mixin _$CompleteOrderResponse {
  String get code => throw _privateConstructorUsedError;
  bool get status => throw _privateConstructorUsedError;
  String get path => throw _privateConstructorUsedError;
  String get statusCode => throw _privateConstructorUsedError;
  CompleteOrderData get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CompleteOrderResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteOrderResponseCopyWith<CompleteOrderResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteOrderResponseCopyWith<$Res> {
  factory $CompleteOrderResponseCopyWith(CompleteOrderResponse value,
          $Res Function(CompleteOrderResponse) then) =
      _$CompleteOrderResponseCopyWithImpl<$Res, CompleteOrderResponse>;
  @useResult
  $Res call(
      {String code,
      bool status,
      String path,
      String statusCode,
      CompleteOrderData data,
      String message});

  $CompleteOrderDataCopyWith<$Res> get data;
}

/// @nodoc
class _$CompleteOrderResponseCopyWithImpl<$Res,
        $Val extends CompleteOrderResponse>
    implements $CompleteOrderResponseCopyWith<$Res> {
  _$CompleteOrderResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? path = null,
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      path: null == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as CompleteOrderData,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CompleteOrderDataCopyWith<$Res> get data {
    return $CompleteOrderDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CompleteOrderResponseImplCopyWith<$Res>
    implements $CompleteOrderResponseCopyWith<$Res> {
  factory _$$CompleteOrderResponseImplCopyWith(
          _$CompleteOrderResponseImpl value,
          $Res Function(_$CompleteOrderResponseImpl) then) =
      __$$CompleteOrderResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String code,
      bool status,
      String path,
      String statusCode,
      CompleteOrderData data,
      String message});

  @override
  $CompleteOrderDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$CompleteOrderResponseImplCopyWithImpl<$Res>
    extends _$CompleteOrderResponseCopyWithImpl<$Res,
        _$CompleteOrderResponseImpl>
    implements _$$CompleteOrderResponseImplCopyWith<$Res> {
  __$$CompleteOrderResponseImplCopyWithImpl(_$CompleteOrderResponseImpl _value,
      $Res Function(_$CompleteOrderResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? path = null,
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$CompleteOrderResponseImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      path: null == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as CompleteOrderData,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompleteOrderResponseImpl implements _CompleteOrderResponse {
  const _$CompleteOrderResponseImpl(
      {required this.code,
      required this.status,
      required this.path,
      required this.statusCode,
      required this.data,
      required this.message});

  factory _$CompleteOrderResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompleteOrderResponseImplFromJson(json);

  @override
  final String code;
  @override
  final bool status;
  @override
  final String path;
  @override
  final String statusCode;
  @override
  final CompleteOrderData data;
  @override
  final String message;

  @override
  String toString() {
    return 'CompleteOrderResponse(code: $code, status: $status, path: $path, statusCode: $statusCode, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteOrderResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, status, path, statusCode, data, message);

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteOrderResponseImplCopyWith<_$CompleteOrderResponseImpl>
      get copyWith => __$$CompleteOrderResponseImplCopyWithImpl<
          _$CompleteOrderResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompleteOrderResponseImplToJson(
      this,
    );
  }
}

abstract class _CompleteOrderResponse implements CompleteOrderResponse {
  const factory _CompleteOrderResponse(
      {required final String code,
      required final bool status,
      required final String path,
      required final String statusCode,
      required final CompleteOrderData data,
      required final String message}) = _$CompleteOrderResponseImpl;

  factory _CompleteOrderResponse.fromJson(Map<String, dynamic> json) =
      _$CompleteOrderResponseImpl.fromJson;

  @override
  String get code;
  @override
  bool get status;
  @override
  String get path;
  @override
  String get statusCode;
  @override
  CompleteOrderData get data;
  @override
  String get message;

  /// Create a copy of CompleteOrderResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteOrderResponseImplCopyWith<_$CompleteOrderResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CompleteOrderData _$CompleteOrderDataFromJson(Map<String, dynamic> json) {
  return _CompleteOrderData.fromJson(json);
}

/// @nodoc
mixin _$CompleteOrderData {
  String get message => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this CompleteOrderData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompleteOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteOrderDataCopyWith<CompleteOrderData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteOrderDataCopyWith<$Res> {
  factory $CompleteOrderDataCopyWith(
          CompleteOrderData value, $Res Function(CompleteOrderData) then) =
      _$CompleteOrderDataCopyWithImpl<$Res, CompleteOrderData>;
  @useResult
  $Res call({String message, String status});
}

/// @nodoc
class _$CompleteOrderDataCopyWithImpl<$Res, $Val extends CompleteOrderData>
    implements $CompleteOrderDataCopyWith<$Res> {
  _$CompleteOrderDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompleteOrderDataImplCopyWith<$Res>
    implements $CompleteOrderDataCopyWith<$Res> {
  factory _$$CompleteOrderDataImplCopyWith(_$CompleteOrderDataImpl value,
          $Res Function(_$CompleteOrderDataImpl) then) =
      __$$CompleteOrderDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String status});
}

/// @nodoc
class __$$CompleteOrderDataImplCopyWithImpl<$Res>
    extends _$CompleteOrderDataCopyWithImpl<$Res, _$CompleteOrderDataImpl>
    implements _$$CompleteOrderDataImplCopyWith<$Res> {
  __$$CompleteOrderDataImplCopyWithImpl(_$CompleteOrderDataImpl _value,
      $Res Function(_$CompleteOrderDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of CompleteOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? status = null,
  }) {
    return _then(_$CompleteOrderDataImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompleteOrderDataImpl implements _CompleteOrderData {
  const _$CompleteOrderDataImpl({required this.message, required this.status});

  factory _$CompleteOrderDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompleteOrderDataImplFromJson(json);

  @override
  final String message;
  @override
  final String status;

  @override
  String toString() {
    return 'CompleteOrderData(message: $message, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteOrderDataImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, status);

  /// Create a copy of CompleteOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteOrderDataImplCopyWith<_$CompleteOrderDataImpl> get copyWith =>
      __$$CompleteOrderDataImplCopyWithImpl<_$CompleteOrderDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompleteOrderDataImplToJson(
      this,
    );
  }
}

abstract class _CompleteOrderData implements CompleteOrderData {
  const factory _CompleteOrderData(
      {required final String message,
      required final String status}) = _$CompleteOrderDataImpl;

  factory _CompleteOrderData.fromJson(Map<String, dynamic> json) =
      _$CompleteOrderDataImpl.fromJson;

  @override
  String get message;
  @override
  String get status;

  /// Create a copy of CompleteOrderData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteOrderDataImplCopyWith<_$CompleteOrderDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
