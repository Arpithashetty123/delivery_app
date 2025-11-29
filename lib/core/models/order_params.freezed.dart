// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderParams _$OrderParamsFromJson(Map<String, dynamic> json) {
  return _OrderParams.fromJson(json);
}

/// @nodoc
mixin _$OrderParams {
  String get id => throw _privateConstructorUsedError;
  String get deliveryId => throw _privateConstructorUsedError;
  DeliveryType? get deliveryType => throw _privateConstructorUsedError;
  String? get deliveryAt => throw _privateConstructorUsedError;

  /// Serializes this OrderParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderParamsCopyWith<OrderParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderParamsCopyWith<$Res> {
  factory $OrderParamsCopyWith(
          OrderParams value, $Res Function(OrderParams) then) =
      _$OrderParamsCopyWithImpl<$Res, OrderParams>;
  @useResult
  $Res call(
      {String id,
      String deliveryId,
      DeliveryType? deliveryType,
      String? deliveryAt});
}

/// @nodoc
class _$OrderParamsCopyWithImpl<$Res, $Val extends OrderParams>
    implements $OrderParamsCopyWith<$Res> {
  _$OrderParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = null,
    Object? deliveryType = freezed,
    Object? deliveryAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryType: freezed == deliveryType
          ? _value.deliveryType
          : deliveryType // ignore: cast_nullable_to_non_nullable
              as DeliveryType?,
      deliveryAt: freezed == deliveryAt
          ? _value.deliveryAt
          : deliveryAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderParamsImplCopyWith<$Res>
    implements $OrderParamsCopyWith<$Res> {
  factory _$$OrderParamsImplCopyWith(
          _$OrderParamsImpl value, $Res Function(_$OrderParamsImpl) then) =
      __$$OrderParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String deliveryId,
      DeliveryType? deliveryType,
      String? deliveryAt});
}

/// @nodoc
class __$$OrderParamsImplCopyWithImpl<$Res>
    extends _$OrderParamsCopyWithImpl<$Res, _$OrderParamsImpl>
    implements _$$OrderParamsImplCopyWith<$Res> {
  __$$OrderParamsImplCopyWithImpl(
      _$OrderParamsImpl _value, $Res Function(_$OrderParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = null,
    Object? deliveryType = freezed,
    Object? deliveryAt = freezed,
  }) {
    return _then(_$OrderParamsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryType: freezed == deliveryType
          ? _value.deliveryType
          : deliveryType // ignore: cast_nullable_to_non_nullable
              as DeliveryType?,
      deliveryAt: freezed == deliveryAt
          ? _value.deliveryAt
          : deliveryAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderParamsImpl implements _OrderParams {
  const _$OrderParamsImpl(
      {required this.id,
      required this.deliveryId,
      this.deliveryType,
      this.deliveryAt});

  factory _$OrderParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderParamsImplFromJson(json);

  @override
  final String id;
  @override
  final String deliveryId;
  @override
  final DeliveryType? deliveryType;
  @override
  final String? deliveryAt;

  @override
  String toString() {
    return 'OrderParams(id: $id, deliveryId: $deliveryId, deliveryType: $deliveryType, deliveryAt: $deliveryAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderParamsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deliveryId, deliveryId) ||
                other.deliveryId == deliveryId) &&
            (identical(other.deliveryType, deliveryType) ||
                other.deliveryType == deliveryType) &&
            (identical(other.deliveryAt, deliveryAt) ||
                other.deliveryAt == deliveryAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, deliveryId, deliveryType, deliveryAt);

  /// Create a copy of OrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderParamsImplCopyWith<_$OrderParamsImpl> get copyWith =>
      __$$OrderParamsImplCopyWithImpl<_$OrderParamsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderParamsImplToJson(
      this,
    );
  }
}

abstract class _OrderParams implements OrderParams {
  const factory _OrderParams(
      {required final String id,
      required final String deliveryId,
      final DeliveryType? deliveryType,
      final String? deliveryAt}) = _$OrderParamsImpl;

  factory _OrderParams.fromJson(Map<String, dynamic> json) =
      _$OrderParamsImpl.fromJson;

  @override
  String get id;
  @override
  String get deliveryId;
  @override
  DeliveryType? get deliveryType;
  @override
  String? get deliveryAt;

  /// Create a copy of OrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderParamsImplCopyWith<_$OrderParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderNote _$OrderNoteFromJson(Map<String, dynamic> json) {
  return _OrderNote.fromJson(json);
}

/// @nodoc
mixin _$OrderNote {
  String? get customerNote => throw _privateConstructorUsedError;
  String? get orderInstructions => throw _privateConstructorUsedError;
  String? get deliveryInstructions => throw _privateConstructorUsedError;

  /// Serializes this OrderNote to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderNoteCopyWith<OrderNote> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderNoteCopyWith<$Res> {
  factory $OrderNoteCopyWith(OrderNote value, $Res Function(OrderNote) then) =
      _$OrderNoteCopyWithImpl<$Res, OrderNote>;
  @useResult
  $Res call(
      {String? customerNote,
      String? orderInstructions,
      String? deliveryInstructions});
}

/// @nodoc
class _$OrderNoteCopyWithImpl<$Res, $Val extends OrderNote>
    implements $OrderNoteCopyWith<$Res> {
  _$OrderNoteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerNote = freezed,
    Object? orderInstructions = freezed,
    Object? deliveryInstructions = freezed,
  }) {
    return _then(_value.copyWith(
      customerNote: freezed == customerNote
          ? _value.customerNote
          : customerNote // ignore: cast_nullable_to_non_nullable
              as String?,
      orderInstructions: freezed == orderInstructions
          ? _value.orderInstructions
          : orderInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryInstructions: freezed == deliveryInstructions
          ? _value.deliveryInstructions
          : deliveryInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderNoteImplCopyWith<$Res>
    implements $OrderNoteCopyWith<$Res> {
  factory _$$OrderNoteImplCopyWith(
          _$OrderNoteImpl value, $Res Function(_$OrderNoteImpl) then) =
      __$$OrderNoteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? customerNote,
      String? orderInstructions,
      String? deliveryInstructions});
}

/// @nodoc
class __$$OrderNoteImplCopyWithImpl<$Res>
    extends _$OrderNoteCopyWithImpl<$Res, _$OrderNoteImpl>
    implements _$$OrderNoteImplCopyWith<$Res> {
  __$$OrderNoteImplCopyWithImpl(
      _$OrderNoteImpl _value, $Res Function(_$OrderNoteImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerNote = freezed,
    Object? orderInstructions = freezed,
    Object? deliveryInstructions = freezed,
  }) {
    return _then(_$OrderNoteImpl(
      customerNote: freezed == customerNote
          ? _value.customerNote
          : customerNote // ignore: cast_nullable_to_non_nullable
              as String?,
      orderInstructions: freezed == orderInstructions
          ? _value.orderInstructions
          : orderInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryInstructions: freezed == deliveryInstructions
          ? _value.deliveryInstructions
          : deliveryInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderNoteImpl implements _OrderNote {
  const _$OrderNoteImpl(
      {this.customerNote, this.orderInstructions, this.deliveryInstructions});

  factory _$OrderNoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderNoteImplFromJson(json);

  @override
  final String? customerNote;
  @override
  final String? orderInstructions;
  @override
  final String? deliveryInstructions;

  @override
  String toString() {
    return 'OrderNote(customerNote: $customerNote, orderInstructions: $orderInstructions, deliveryInstructions: $deliveryInstructions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderNoteImpl &&
            (identical(other.customerNote, customerNote) ||
                other.customerNote == customerNote) &&
            (identical(other.orderInstructions, orderInstructions) ||
                other.orderInstructions == orderInstructions) &&
            (identical(other.deliveryInstructions, deliveryInstructions) ||
                other.deliveryInstructions == deliveryInstructions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, customerNote, orderInstructions, deliveryInstructions);

  /// Create a copy of OrderNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderNoteImplCopyWith<_$OrderNoteImpl> get copyWith =>
      __$$OrderNoteImplCopyWithImpl<_$OrderNoteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderNoteImplToJson(
      this,
    );
  }
}

abstract class _OrderNote implements OrderNote {
  const factory _OrderNote(
      {final String? customerNote,
      final String? orderInstructions,
      final String? deliveryInstructions}) = _$OrderNoteImpl;

  factory _OrderNote.fromJson(Map<String, dynamic> json) =
      _$OrderNoteImpl.fromJson;

  @override
  String? get customerNote;
  @override
  String? get orderInstructions;
  @override
  String? get deliveryInstructions;

  /// Create a copy of OrderNote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderNoteImplCopyWith<_$OrderNoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
