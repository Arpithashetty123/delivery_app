// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_wallet_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionWalletData _$SubscriptionWalletDataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionWalletData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionWalletData {
  num get amount => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  bool get isCreditWallet => throw _privateConstructorUsedError;
  num get creditLimit => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionWalletData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionWalletData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionWalletDataCopyWith<SubscriptionWalletData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionWalletDataCopyWith<$Res> {
  factory $SubscriptionWalletDataCopyWith(SubscriptionWalletData value,
          $Res Function(SubscriptionWalletData) then) =
      _$SubscriptionWalletDataCopyWithImpl<$Res, SubscriptionWalletData>;
  @useResult
  $Res call({num amount, String type, bool isCreditWallet, num creditLimit});
}

/// @nodoc
class _$SubscriptionWalletDataCopyWithImpl<$Res,
        $Val extends SubscriptionWalletData>
    implements $SubscriptionWalletDataCopyWith<$Res> {
  _$SubscriptionWalletDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionWalletData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? type = null,
    Object? isCreditWallet = null,
    Object? creditLimit = null,
  }) {
    return _then(_value.copyWith(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      isCreditWallet: null == isCreditWallet
          ? _value.isCreditWallet
          : isCreditWallet // ignore: cast_nullable_to_non_nullable
              as bool,
      creditLimit: null == creditLimit
          ? _value.creditLimit
          : creditLimit // ignore: cast_nullable_to_non_nullable
              as num,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionWalletDataImplCopyWith<$Res>
    implements $SubscriptionWalletDataCopyWith<$Res> {
  factory _$$SubscriptionWalletDataImplCopyWith(
          _$SubscriptionWalletDataImpl value,
          $Res Function(_$SubscriptionWalletDataImpl) then) =
      __$$SubscriptionWalletDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({num amount, String type, bool isCreditWallet, num creditLimit});
}

/// @nodoc
class __$$SubscriptionWalletDataImplCopyWithImpl<$Res>
    extends _$SubscriptionWalletDataCopyWithImpl<$Res,
        _$SubscriptionWalletDataImpl>
    implements _$$SubscriptionWalletDataImplCopyWith<$Res> {
  __$$SubscriptionWalletDataImplCopyWithImpl(
      _$SubscriptionWalletDataImpl _value,
      $Res Function(_$SubscriptionWalletDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionWalletData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? type = null,
    Object? isCreditWallet = null,
    Object? creditLimit = null,
  }) {
    return _then(_$SubscriptionWalletDataImpl(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      isCreditWallet: null == isCreditWallet
          ? _value.isCreditWallet
          : isCreditWallet // ignore: cast_nullable_to_non_nullable
              as bool,
      creditLimit: null == creditLimit
          ? _value.creditLimit
          : creditLimit // ignore: cast_nullable_to_non_nullable
              as num,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionWalletDataImpl implements _SubscriptionWalletData {
  const _$SubscriptionWalletDataImpl(
      {required this.amount,
      required this.type,
      required this.isCreditWallet,
      required this.creditLimit});

  factory _$SubscriptionWalletDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionWalletDataImplFromJson(json);

  @override
  final num amount;
  @override
  final String type;
  @override
  final bool isCreditWallet;
  @override
  final num creditLimit;

  @override
  String toString() {
    return 'SubscriptionWalletData(amount: $amount, type: $type, isCreditWallet: $isCreditWallet, creditLimit: $creditLimit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionWalletDataImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isCreditWallet, isCreditWallet) ||
                other.isCreditWallet == isCreditWallet) &&
            (identical(other.creditLimit, creditLimit) ||
                other.creditLimit == creditLimit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, amount, type, isCreditWallet, creditLimit);

  /// Create a copy of SubscriptionWalletData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionWalletDataImplCopyWith<_$SubscriptionWalletDataImpl>
      get copyWith => __$$SubscriptionWalletDataImplCopyWithImpl<
          _$SubscriptionWalletDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionWalletDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionWalletData implements SubscriptionWalletData {
  const factory _SubscriptionWalletData(
      {required final num amount,
      required final String type,
      required final bool isCreditWallet,
      required final num creditLimit}) = _$SubscriptionWalletDataImpl;

  factory _SubscriptionWalletData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionWalletDataImpl.fromJson;

  @override
  num get amount;
  @override
  String get type;
  @override
  bool get isCreditWallet;
  @override
  num get creditLimit;

  /// Create a copy of SubscriptionWalletData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionWalletDataImplCopyWith<_$SubscriptionWalletDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
