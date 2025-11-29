// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Member _$MemberFromJson(Map<String, dynamic> json) {
  return _Member.fromJson(json);
}

/// @nodoc
mixin _$Member {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get storeId => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get storeName => throw _privateConstructorUsedError;
  String? get roleName => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(includeToJson: false)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String? get roleId => throw _privateConstructorUsedError;

  /// Serializes this Member to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberCopyWith<Member> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberCopyWith<$Res> {
  factory $MemberCopyWith(Member value, $Res Function(Member) then) =
      _$MemberCopyWithImpl<$Res, Member>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String storeId,
      String? uid,
      String? storeName,
      String? roleName,
      String type,
      @JsonKey(includeToJson: false) DateTime? createdAt,
      DateTime? updatedAt,
      String? roleId});
}

/// @nodoc
class _$MemberCopyWithImpl<$Res, $Val extends Member>
    implements $MemberCopyWith<$Res> {
  _$MemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? uid = freezed,
    Object? storeName = freezed,
    Object? roleName = freezed,
    Object? type = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roleId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      storeName: freezed == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String?,
      roleName: freezed == roleName
          ? _value.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      roleId: freezed == roleId
          ? _value.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MemberImplCopyWith<$Res> implements $MemberCopyWith<$Res> {
  factory _$$MemberImplCopyWith(
          _$MemberImpl value, $Res Function(_$MemberImpl) then) =
      __$$MemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String storeId,
      String? uid,
      String? storeName,
      String? roleName,
      String type,
      @JsonKey(includeToJson: false) DateTime? createdAt,
      DateTime? updatedAt,
      String? roleId});
}

/// @nodoc
class __$$MemberImplCopyWithImpl<$Res>
    extends _$MemberCopyWithImpl<$Res, _$MemberImpl>
    implements _$$MemberImplCopyWith<$Res> {
  __$$MemberImplCopyWithImpl(
      _$MemberImpl _value, $Res Function(_$MemberImpl) _then)
      : super(_value, _then);

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? uid = freezed,
    Object? storeName = freezed,
    Object? roleName = freezed,
    Object? type = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roleId = freezed,
  }) {
    return _then(_$MemberImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      storeName: freezed == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String?,
      roleName: freezed == roleName
          ? _value.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      roleId: freezed == roleId
          ? _value.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberImpl implements _Member {
  const _$MemberImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.storeId,
      this.uid,
      this.storeName,
      this.roleName,
      required this.type,
      @JsonKey(includeToJson: false) required this.createdAt,
      required this.updatedAt,
      required this.roleId});

  factory _$MemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$MemberImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String storeId;
  @override
  final String? uid;
  @override
  final String? storeName;
  @override
  final String? roleName;
  @override
  final String type;
  @override
  @JsonKey(includeToJson: false)
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? roleId;

  @override
  String toString() {
    return 'Member(id: $id, storeId: $storeId, uid: $uid, storeName: $storeName, roleName: $roleName, type: $type, createdAt: $createdAt, updatedAt: $updatedAt, roleId: $roleId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.roleId, roleId) || other.roleId == roleId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, storeId, uid, storeName,
      roleName, type, createdAt, updatedAt, roleId);

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberImplCopyWith<_$MemberImpl> get copyWith =>
      __$$MemberImplCopyWithImpl<_$MemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberImplToJson(
      this,
    );
  }
}

abstract class _Member implements Member {
  const factory _Member(
      {@JsonKey(name: '_id') required final String id,
      required final String storeId,
      final String? uid,
      final String? storeName,
      final String? roleName,
      required final String type,
      @JsonKey(includeToJson: false) required final DateTime? createdAt,
      required final DateTime? updatedAt,
      required final String? roleId}) = _$MemberImpl;

  factory _Member.fromJson(Map<String, dynamic> json) = _$MemberImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get storeId;
  @override
  String? get uid;
  @override
  String? get storeName;
  @override
  String? get roleName;
  @override
  String get type;
  @override
  @JsonKey(includeToJson: false)
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  String? get roleId;

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberImplCopyWith<_$MemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LiveOrderIds _$LiveOrderIdsFromJson(Map<String, dynamic> json) {
  return _LiveOrderIds.fromJson(json);
}

/// @nodoc
mixin _$LiveOrderIds {
  List<String> get orderIds => throw _privateConstructorUsedError;

  /// Serializes this LiveOrderIds to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LiveOrderIds
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiveOrderIdsCopyWith<LiveOrderIds> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiveOrderIdsCopyWith<$Res> {
  factory $LiveOrderIdsCopyWith(
          LiveOrderIds value, $Res Function(LiveOrderIds) then) =
      _$LiveOrderIdsCopyWithImpl<$Res, LiveOrderIds>;
  @useResult
  $Res call({List<String> orderIds});
}

/// @nodoc
class _$LiveOrderIdsCopyWithImpl<$Res, $Val extends LiveOrderIds>
    implements $LiveOrderIdsCopyWith<$Res> {
  _$LiveOrderIdsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LiveOrderIds
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderIds = null,
  }) {
    return _then(_value.copyWith(
      orderIds: null == orderIds
          ? _value.orderIds
          : orderIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LiveOrderIdsImplCopyWith<$Res>
    implements $LiveOrderIdsCopyWith<$Res> {
  factory _$$LiveOrderIdsImplCopyWith(
          _$LiveOrderIdsImpl value, $Res Function(_$LiveOrderIdsImpl) then) =
      __$$LiveOrderIdsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> orderIds});
}

/// @nodoc
class __$$LiveOrderIdsImplCopyWithImpl<$Res>
    extends _$LiveOrderIdsCopyWithImpl<$Res, _$LiveOrderIdsImpl>
    implements _$$LiveOrderIdsImplCopyWith<$Res> {
  __$$LiveOrderIdsImplCopyWithImpl(
      _$LiveOrderIdsImpl _value, $Res Function(_$LiveOrderIdsImpl) _then)
      : super(_value, _then);

  /// Create a copy of LiveOrderIds
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderIds = null,
  }) {
    return _then(_$LiveOrderIdsImpl(
      orderIds: null == orderIds
          ? _value._orderIds
          : orderIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LiveOrderIdsImpl implements _LiveOrderIds {
  const _$LiveOrderIdsImpl({required final List<String> orderIds})
      : _orderIds = orderIds;

  factory _$LiveOrderIdsImpl.fromJson(Map<String, dynamic> json) =>
      _$$LiveOrderIdsImplFromJson(json);

  final List<String> _orderIds;
  @override
  List<String> get orderIds {
    if (_orderIds is EqualUnmodifiableListView) return _orderIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orderIds);
  }

  @override
  String toString() {
    return 'LiveOrderIds(orderIds: $orderIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiveOrderIdsImpl &&
            const DeepCollectionEquality().equals(other._orderIds, _orderIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_orderIds));

  /// Create a copy of LiveOrderIds
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiveOrderIdsImplCopyWith<_$LiveOrderIdsImpl> get copyWith =>
      __$$LiveOrderIdsImplCopyWithImpl<_$LiveOrderIdsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LiveOrderIdsImplToJson(
      this,
    );
  }
}

abstract class _LiveOrderIds implements LiveOrderIds {
  const factory _LiveOrderIds({required final List<String> orderIds}) =
      _$LiveOrderIdsImpl;

  factory _LiveOrderIds.fromJson(Map<String, dynamic> json) =
      _$LiveOrderIdsImpl.fromJson;

  @override
  List<String> get orderIds;

  /// Create a copy of LiveOrderIds
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiveOrderIdsImplCopyWith<_$LiveOrderIdsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
