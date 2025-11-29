// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CompleteOrderState {
  bool get loading => throw _privateConstructorUsedError;
  OrderGroupUpdateData get data => throw _privateConstructorUsedError;

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteOrderStateCopyWith<CompleteOrderState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteOrderStateCopyWith<$Res> {
  factory $CompleteOrderStateCopyWith(
          CompleteOrderState value, $Res Function(CompleteOrderState) then) =
      _$CompleteOrderStateCopyWithImpl<$Res, CompleteOrderState>;
  @useResult
  $Res call({bool loading, OrderGroupUpdateData data});

  $OrderGroupUpdateDataCopyWith<$Res> get data;
}

/// @nodoc
class _$CompleteOrderStateCopyWithImpl<$Res, $Val extends CompleteOrderState>
    implements $CompleteOrderStateCopyWith<$Res> {
  _$CompleteOrderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as OrderGroupUpdateData,
    ) as $Val);
  }

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderGroupUpdateDataCopyWith<$Res> get data {
    return $OrderGroupUpdateDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CompleteOrderStateImplCopyWith<$Res>
    implements $CompleteOrderStateCopyWith<$Res> {
  factory _$$CompleteOrderStateImplCopyWith(_$CompleteOrderStateImpl value,
          $Res Function(_$CompleteOrderStateImpl) then) =
      __$$CompleteOrderStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool loading, OrderGroupUpdateData data});

  @override
  $OrderGroupUpdateDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$CompleteOrderStateImplCopyWithImpl<$Res>
    extends _$CompleteOrderStateCopyWithImpl<$Res, _$CompleteOrderStateImpl>
    implements _$$CompleteOrderStateImplCopyWith<$Res> {
  __$$CompleteOrderStateImplCopyWithImpl(_$CompleteOrderStateImpl _value,
      $Res Function(_$CompleteOrderStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? data = null,
  }) {
    return _then(_$CompleteOrderStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as OrderGroupUpdateData,
    ));
  }
}

/// @nodoc

class _$CompleteOrderStateImpl implements _CompleteOrderState {
  const _$CompleteOrderStateImpl({this.loading = false, required this.data});

  @override
  @JsonKey()
  final bool loading;
  @override
  final OrderGroupUpdateData data;

  @override
  String toString() {
    return 'CompleteOrderState(loading: $loading, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteOrderStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.data, data) || other.data == data));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loading, data);

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteOrderStateImplCopyWith<_$CompleteOrderStateImpl> get copyWith =>
      __$$CompleteOrderStateImplCopyWithImpl<_$CompleteOrderStateImpl>(
          this, _$identity);
}

abstract class _CompleteOrderState implements CompleteOrderState {
  const factory _CompleteOrderState(
      {final bool loading,
      required final OrderGroupUpdateData data}) = _$CompleteOrderStateImpl;

  @override
  bool get loading;
  @override
  OrderGroupUpdateData get data;

  /// Create a copy of CompleteOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteOrderStateImplCopyWith<_$CompleteOrderStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
