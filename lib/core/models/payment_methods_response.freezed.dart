// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_methods_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentMethodsResponse _$PaymentMethodsResponseFromJson(
    Map<String, dynamic> json) {
  return _PaymentMethodsResponse.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethodsResponse {
  bool get status => throw _privateConstructorUsedError;
  String get path => throw _privateConstructorUsedError;
  String get statusCode => throw _privateConstructorUsedError;
  PaymentMethodsData get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this PaymentMethodsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentMethodsResponseCopyWith<PaymentMethodsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodsResponseCopyWith<$Res> {
  factory $PaymentMethodsResponseCopyWith(PaymentMethodsResponse value,
          $Res Function(PaymentMethodsResponse) then) =
      _$PaymentMethodsResponseCopyWithImpl<$Res, PaymentMethodsResponse>;
  @useResult
  $Res call(
      {bool status,
      String path,
      String statusCode,
      PaymentMethodsData data,
      String message});

  $PaymentMethodsDataCopyWith<$Res> get data;
}

/// @nodoc
class _$PaymentMethodsResponseCopyWithImpl<$Res,
        $Val extends PaymentMethodsResponse>
    implements $PaymentMethodsResponseCopyWith<$Res> {
  _$PaymentMethodsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? path = null,
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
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
              as PaymentMethodsData,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodsDataCopyWith<$Res> get data {
    return $PaymentMethodsDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentMethodsResponseImplCopyWith<$Res>
    implements $PaymentMethodsResponseCopyWith<$Res> {
  factory _$$PaymentMethodsResponseImplCopyWith(
          _$PaymentMethodsResponseImpl value,
          $Res Function(_$PaymentMethodsResponseImpl) then) =
      __$$PaymentMethodsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool status,
      String path,
      String statusCode,
      PaymentMethodsData data,
      String message});

  @override
  $PaymentMethodsDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$PaymentMethodsResponseImplCopyWithImpl<$Res>
    extends _$PaymentMethodsResponseCopyWithImpl<$Res,
        _$PaymentMethodsResponseImpl>
    implements _$$PaymentMethodsResponseImplCopyWith<$Res> {
  __$$PaymentMethodsResponseImplCopyWithImpl(
      _$PaymentMethodsResponseImpl _value,
      $Res Function(_$PaymentMethodsResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? path = null,
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$PaymentMethodsResponseImpl(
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
              as PaymentMethodsData,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentMethodsResponseImpl implements _PaymentMethodsResponse {
  const _$PaymentMethodsResponseImpl(
      {required this.status,
      required this.path,
      required this.statusCode,
      required this.data,
      required this.message});

  factory _$PaymentMethodsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodsResponseImplFromJson(json);

  @override
  final bool status;
  @override
  final String path;
  @override
  final String statusCode;
  @override
  final PaymentMethodsData data;
  @override
  final String message;

  @override
  String toString() {
    return 'PaymentMethodsResponse(status: $status, path: $path, statusCode: $statusCode, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodsResponseImpl &&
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
      Object.hash(runtimeType, status, path, statusCode, data, message);

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodsResponseImplCopyWith<_$PaymentMethodsResponseImpl>
      get copyWith => __$$PaymentMethodsResponseImplCopyWithImpl<
          _$PaymentMethodsResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodsResponseImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethodsResponse implements PaymentMethodsResponse {
  const factory _PaymentMethodsResponse(
      {required final bool status,
      required final String path,
      required final String statusCode,
      required final PaymentMethodsData data,
      required final String message}) = _$PaymentMethodsResponseImpl;

  factory _PaymentMethodsResponse.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodsResponseImpl.fromJson;

  @override
  bool get status;
  @override
  String get path;
  @override
  String get statusCode;
  @override
  PaymentMethodsData get data;
  @override
  String get message;

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentMethodsResponseImplCopyWith<_$PaymentMethodsResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentMethodsData _$PaymentMethodsDataFromJson(Map<String, dynamic> json) {
  return _PaymentMethodsData.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethodsData {
  bool? get onlinePayment => throw _privateConstructorUsedError;
  OnlinePaymentData? get onlinePaymentData =>
      throw _privateConstructorUsedError;
  bool? get cashOnDelivery => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this PaymentMethodsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentMethodsDataCopyWith<PaymentMethodsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodsDataCopyWith<$Res> {
  factory $PaymentMethodsDataCopyWith(
          PaymentMethodsData value, $Res Function(PaymentMethodsData) then) =
      _$PaymentMethodsDataCopyWithImpl<$Res, PaymentMethodsData>;
  @useResult
  $Res call(
      {bool? onlinePayment,
      OnlinePaymentData? onlinePaymentData,
      bool? cashOnDelivery,
      String? message});

  $OnlinePaymentDataCopyWith<$Res>? get onlinePaymentData;
}

/// @nodoc
class _$PaymentMethodsDataCopyWithImpl<$Res, $Val extends PaymentMethodsData>
    implements $PaymentMethodsDataCopyWith<$Res> {
  _$PaymentMethodsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? onlinePayment = freezed,
    Object? onlinePaymentData = freezed,
    Object? cashOnDelivery = freezed,
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      onlinePayment: freezed == onlinePayment
          ? _value.onlinePayment
          : onlinePayment // ignore: cast_nullable_to_non_nullable
              as bool?,
      onlinePaymentData: freezed == onlinePaymentData
          ? _value.onlinePaymentData
          : onlinePaymentData // ignore: cast_nullable_to_non_nullable
              as OnlinePaymentData?,
      cashOnDelivery: freezed == cashOnDelivery
          ? _value.cashOnDelivery
          : cashOnDelivery // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OnlinePaymentDataCopyWith<$Res>? get onlinePaymentData {
    if (_value.onlinePaymentData == null) {
      return null;
    }

    return $OnlinePaymentDataCopyWith<$Res>(_value.onlinePaymentData!, (value) {
      return _then(_value.copyWith(onlinePaymentData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentMethodsDataImplCopyWith<$Res>
    implements $PaymentMethodsDataCopyWith<$Res> {
  factory _$$PaymentMethodsDataImplCopyWith(_$PaymentMethodsDataImpl value,
          $Res Function(_$PaymentMethodsDataImpl) then) =
      __$$PaymentMethodsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? onlinePayment,
      OnlinePaymentData? onlinePaymentData,
      bool? cashOnDelivery,
      String? message});

  @override
  $OnlinePaymentDataCopyWith<$Res>? get onlinePaymentData;
}

/// @nodoc
class __$$PaymentMethodsDataImplCopyWithImpl<$Res>
    extends _$PaymentMethodsDataCopyWithImpl<$Res, _$PaymentMethodsDataImpl>
    implements _$$PaymentMethodsDataImplCopyWith<$Res> {
  __$$PaymentMethodsDataImplCopyWithImpl(_$PaymentMethodsDataImpl _value,
      $Res Function(_$PaymentMethodsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? onlinePayment = freezed,
    Object? onlinePaymentData = freezed,
    Object? cashOnDelivery = freezed,
    Object? message = freezed,
  }) {
    return _then(_$PaymentMethodsDataImpl(
      onlinePayment: freezed == onlinePayment
          ? _value.onlinePayment
          : onlinePayment // ignore: cast_nullable_to_non_nullable
              as bool?,
      onlinePaymentData: freezed == onlinePaymentData
          ? _value.onlinePaymentData
          : onlinePaymentData // ignore: cast_nullable_to_non_nullable
              as OnlinePaymentData?,
      cashOnDelivery: freezed == cashOnDelivery
          ? _value.cashOnDelivery
          : cashOnDelivery // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentMethodsDataImpl implements _PaymentMethodsData {
  const _$PaymentMethodsDataImpl(
      {this.onlinePayment,
      this.onlinePaymentData,
      this.cashOnDelivery,
      this.message});

  factory _$PaymentMethodsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodsDataImplFromJson(json);

  @override
  final bool? onlinePayment;
  @override
  final OnlinePaymentData? onlinePaymentData;
  @override
  final bool? cashOnDelivery;
  @override
  final String? message;

  @override
  String toString() {
    return 'PaymentMethodsData(onlinePayment: $onlinePayment, onlinePaymentData: $onlinePaymentData, cashOnDelivery: $cashOnDelivery, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodsDataImpl &&
            (identical(other.onlinePayment, onlinePayment) ||
                other.onlinePayment == onlinePayment) &&
            (identical(other.onlinePaymentData, onlinePaymentData) ||
                other.onlinePaymentData == onlinePaymentData) &&
            (identical(other.cashOnDelivery, cashOnDelivery) ||
                other.cashOnDelivery == cashOnDelivery) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, onlinePayment, onlinePaymentData, cashOnDelivery, message);

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodsDataImplCopyWith<_$PaymentMethodsDataImpl> get copyWith =>
      __$$PaymentMethodsDataImplCopyWithImpl<_$PaymentMethodsDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodsDataImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethodsData implements PaymentMethodsData {
  const factory _PaymentMethodsData(
      {final bool? onlinePayment,
      final OnlinePaymentData? onlinePaymentData,
      final bool? cashOnDelivery,
      final String? message}) = _$PaymentMethodsDataImpl;

  factory _PaymentMethodsData.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodsDataImpl.fromJson;

  @override
  bool? get onlinePayment;
  @override
  OnlinePaymentData? get onlinePaymentData;
  @override
  bool? get cashOnDelivery;
  @override
  String? get message;

  /// Create a copy of PaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentMethodsDataImplCopyWith<_$PaymentMethodsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnlinePaymentData _$OnlinePaymentDataFromJson(Map<String, dynamic> json) {
  return _OnlinePaymentData.fromJson(json);
}

/// @nodoc
mixin _$OnlinePaymentData {
  String get status => throw _privateConstructorUsedError;
  String get paymentSessionId => throw _privateConstructorUsedError;
  String get paymentUrl => throw _privateConstructorUsedError;
  String get paymentGatewayType => throw _privateConstructorUsedError;
  String get qrCode => throw _privateConstructorUsedError;

  /// Serializes this OnlinePaymentData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnlinePaymentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnlinePaymentDataCopyWith<OnlinePaymentData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnlinePaymentDataCopyWith<$Res> {
  factory $OnlinePaymentDataCopyWith(
          OnlinePaymentData value, $Res Function(OnlinePaymentData) then) =
      _$OnlinePaymentDataCopyWithImpl<$Res, OnlinePaymentData>;
  @useResult
  $Res call(
      {String status,
      String paymentSessionId,
      String paymentUrl,
      String paymentGatewayType,
      String qrCode});
}

/// @nodoc
class _$OnlinePaymentDataCopyWithImpl<$Res, $Val extends OnlinePaymentData>
    implements $OnlinePaymentDataCopyWith<$Res> {
  _$OnlinePaymentDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnlinePaymentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? paymentSessionId = null,
    Object? paymentUrl = null,
    Object? paymentGatewayType = null,
    Object? qrCode = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentSessionId: null == paymentSessionId
          ? _value.paymentSessionId
          : paymentSessionId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentUrl: null == paymentUrl
          ? _value.paymentUrl
          : paymentUrl // ignore: cast_nullable_to_non_nullable
              as String,
      paymentGatewayType: null == paymentGatewayType
          ? _value.paymentGatewayType
          : paymentGatewayType // ignore: cast_nullable_to_non_nullable
              as String,
      qrCode: null == qrCode
          ? _value.qrCode
          : qrCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnlinePaymentDataImplCopyWith<$Res>
    implements $OnlinePaymentDataCopyWith<$Res> {
  factory _$$OnlinePaymentDataImplCopyWith(_$OnlinePaymentDataImpl value,
          $Res Function(_$OnlinePaymentDataImpl) then) =
      __$$OnlinePaymentDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String status,
      String paymentSessionId,
      String paymentUrl,
      String paymentGatewayType,
      String qrCode});
}

/// @nodoc
class __$$OnlinePaymentDataImplCopyWithImpl<$Res>
    extends _$OnlinePaymentDataCopyWithImpl<$Res, _$OnlinePaymentDataImpl>
    implements _$$OnlinePaymentDataImplCopyWith<$Res> {
  __$$OnlinePaymentDataImplCopyWithImpl(_$OnlinePaymentDataImpl _value,
      $Res Function(_$OnlinePaymentDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnlinePaymentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? paymentSessionId = null,
    Object? paymentUrl = null,
    Object? paymentGatewayType = null,
    Object? qrCode = null,
  }) {
    return _then(_$OnlinePaymentDataImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentSessionId: null == paymentSessionId
          ? _value.paymentSessionId
          : paymentSessionId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentUrl: null == paymentUrl
          ? _value.paymentUrl
          : paymentUrl // ignore: cast_nullable_to_non_nullable
              as String,
      paymentGatewayType: null == paymentGatewayType
          ? _value.paymentGatewayType
          : paymentGatewayType // ignore: cast_nullable_to_non_nullable
              as String,
      qrCode: null == qrCode
          ? _value.qrCode
          : qrCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnlinePaymentDataImpl implements _OnlinePaymentData {
  const _$OnlinePaymentDataImpl(
      {required this.status,
      required this.paymentSessionId,
      required this.paymentUrl,
      required this.paymentGatewayType,
      required this.qrCode});

  factory _$OnlinePaymentDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnlinePaymentDataImplFromJson(json);

  @override
  final String status;
  @override
  final String paymentSessionId;
  @override
  final String paymentUrl;
  @override
  final String paymentGatewayType;
  @override
  final String qrCode;

  @override
  String toString() {
    return 'OnlinePaymentData(status: $status, paymentSessionId: $paymentSessionId, paymentUrl: $paymentUrl, paymentGatewayType: $paymentGatewayType, qrCode: $qrCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnlinePaymentDataImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paymentSessionId, paymentSessionId) ||
                other.paymentSessionId == paymentSessionId) &&
            (identical(other.paymentUrl, paymentUrl) ||
                other.paymentUrl == paymentUrl) &&
            (identical(other.paymentGatewayType, paymentGatewayType) ||
                other.paymentGatewayType == paymentGatewayType) &&
            (identical(other.qrCode, qrCode) || other.qrCode == qrCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, paymentSessionId,
      paymentUrl, paymentGatewayType, qrCode);

  /// Create a copy of OnlinePaymentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnlinePaymentDataImplCopyWith<_$OnlinePaymentDataImpl> get copyWith =>
      __$$OnlinePaymentDataImplCopyWithImpl<_$OnlinePaymentDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnlinePaymentDataImplToJson(
      this,
    );
  }
}

abstract class _OnlinePaymentData implements OnlinePaymentData {
  const factory _OnlinePaymentData(
      {required final String status,
      required final String paymentSessionId,
      required final String paymentUrl,
      required final String paymentGatewayType,
      required final String qrCode}) = _$OnlinePaymentDataImpl;

  factory _OnlinePaymentData.fromJson(Map<String, dynamic> json) =
      _$OnlinePaymentDataImpl.fromJson;

  @override
  String get status;
  @override
  String get paymentSessionId;
  @override
  String get paymentUrl;
  @override
  String get paymentGatewayType;
  @override
  String get qrCode;

  /// Create a copy of OnlinePaymentData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnlinePaymentDataImplCopyWith<_$OnlinePaymentDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
