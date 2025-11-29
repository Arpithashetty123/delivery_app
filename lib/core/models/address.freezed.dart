// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Address _$AddressFromJson(Map<String, dynamic> json) {
  return _Address.fromJson(json);
}

/// @nodoc
mixin _$Address {
  @JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
  String get id => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String? get branchId => throw _privateConstructorUsedError;
  List<AddressType> get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String get mobile => throw _privateConstructorUsedError;
  String? get landmark => throw _privateConstructorUsedError;
  String? get locality => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String? get lat => throw _privateConstructorUsedError;
  String? get lng => throw _privateConstructorUsedError;
  String? get address1 => throw _privateConstructorUsedError;
  String? get address2 => throw _privateConstructorUsedError;
  String? get receiverMobileNumber => throw _privateConstructorUsedError;
  String? get receiverName => throw _privateConstructorUsedError;

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddressCopyWith<Address> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressCopyWith<$Res> {
  factory $AddressCopyWith(Address value, $Res Function(Address) then) =
      _$AddressCopyWithImpl<$Res, Address>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
      String id,
      String customerId,
      String? branchId,
      List<AddressType> type,
      String name,
      String? email,
      String mobile,
      String? landmark,
      String? locality,
      String city,
      String state,
      String pincode,
      String? lat,
      String? lng,
      String? address1,
      String? address2,
      String? receiverMobileNumber,
      String? receiverName});
}

/// @nodoc
class _$AddressCopyWithImpl<$Res, $Val extends Address>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? branchId = freezed,
    Object? type = null,
    Object? name = null,
    Object? email = freezed,
    Object? mobile = null,
    Object? landmark = freezed,
    Object? locality = freezed,
    Object? city = null,
    Object? state = null,
    Object? pincode = null,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? address1 = freezed,
    Object? address2 = freezed,
    Object? receiverMobileNumber = freezed,
    Object? receiverName = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      branchId: freezed == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as List<AddressType>,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      mobile: null == mobile
          ? _value.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
      locality: freezed == locality
          ? _value.locality
          : locality // ignore: cast_nullable_to_non_nullable
              as String?,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      address1: freezed == address1
          ? _value.address1
          : address1 // ignore: cast_nullable_to_non_nullable
              as String?,
      address2: freezed == address2
          ? _value.address2
          : address2 // ignore: cast_nullable_to_non_nullable
              as String?,
      receiverMobileNumber: freezed == receiverMobileNumber
          ? _value.receiverMobileNumber
          : receiverMobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      receiverName: freezed == receiverName
          ? _value.receiverName
          : receiverName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddressImplCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$$AddressImplCopyWith(
          _$AddressImpl value, $Res Function(_$AddressImpl) then) =
      __$$AddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
      String id,
      String customerId,
      String? branchId,
      List<AddressType> type,
      String name,
      String? email,
      String mobile,
      String? landmark,
      String? locality,
      String city,
      String state,
      String pincode,
      String? lat,
      String? lng,
      String? address1,
      String? address2,
      String? receiverMobileNumber,
      String? receiverName});
}

/// @nodoc
class __$$AddressImplCopyWithImpl<$Res>
    extends _$AddressCopyWithImpl<$Res, _$AddressImpl>
    implements _$$AddressImplCopyWith<$Res> {
  __$$AddressImplCopyWithImpl(
      _$AddressImpl _value, $Res Function(_$AddressImpl) _then)
      : super(_value, _then);

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? branchId = freezed,
    Object? type = null,
    Object? name = null,
    Object? email = freezed,
    Object? mobile = null,
    Object? landmark = freezed,
    Object? locality = freezed,
    Object? city = null,
    Object? state = null,
    Object? pincode = null,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? address1 = freezed,
    Object? address2 = freezed,
    Object? receiverMobileNumber = freezed,
    Object? receiverName = freezed,
  }) {
    return _then(_$AddressImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      branchId: freezed == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value._type
          : type // ignore: cast_nullable_to_non_nullable
              as List<AddressType>,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      mobile: null == mobile
          ? _value.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
      locality: freezed == locality
          ? _value.locality
          : locality // ignore: cast_nullable_to_non_nullable
              as String?,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      address1: freezed == address1
          ? _value.address1
          : address1 // ignore: cast_nullable_to_non_nullable
              as String?,
      address2: freezed == address2
          ? _value.address2
          : address2 // ignore: cast_nullable_to_non_nullable
              as String?,
      receiverMobileNumber: freezed == receiverMobileNumber
          ? _value.receiverMobileNumber
          : receiverMobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      receiverName: freezed == receiverName
          ? _value.receiverName
          : receiverName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressImpl implements _Address {
  _$AddressImpl(
      {@JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
      required this.id,
      required this.customerId,
      this.branchId,
      required final List<AddressType> type,
      required this.name,
      this.email,
      required this.mobile,
      this.landmark,
      this.locality,
      required this.city,
      required this.state,
      required this.pincode,
      this.lat,
      this.lng,
      this.address1,
      this.address2,
      this.receiverMobileNumber,
      this.receiverName})
      : _type = type;

  factory _$AddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressImplFromJson(json);

  @override
  @JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
  final String id;
  @override
  final String customerId;
  @override
  final String? branchId;
  final List<AddressType> _type;
  @override
  List<AddressType> get type {
    if (_type is EqualUnmodifiableListView) return _type;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_type);
  }

  @override
  final String name;
  @override
  final String? email;
  @override
  final String mobile;
  @override
  final String? landmark;
  @override
  final String? locality;
  @override
  final String city;
  @override
  final String state;
  @override
  final String pincode;
  @override
  final String? lat;
  @override
  final String? lng;
  @override
  final String? address1;
  @override
  final String? address2;
  @override
  final String? receiverMobileNumber;
  @override
  final String? receiverName;

  @override
  String toString() {
    return 'Address(id: $id, customerId: $customerId, branchId: $branchId, type: $type, name: $name, email: $email, mobile: $mobile, landmark: $landmark, locality: $locality, city: $city, state: $state, pincode: $pincode, lat: $lat, lng: $lng, address1: $address1, address2: $address2, receiverMobileNumber: $receiverMobileNumber, receiverName: $receiverName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            const DeepCollectionEquality().equals(other._type, _type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.landmark, landmark) ||
                other.landmark == landmark) &&
            (identical(other.locality, locality) ||
                other.locality == locality) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.address1, address1) ||
                other.address1 == address1) &&
            (identical(other.address2, address2) ||
                other.address2 == address2) &&
            (identical(other.receiverMobileNumber, receiverMobileNumber) ||
                other.receiverMobileNumber == receiverMobileNumber) &&
            (identical(other.receiverName, receiverName) ||
                other.receiverName == receiverName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      customerId,
      branchId,
      const DeepCollectionEquality().hash(_type),
      name,
      email,
      mobile,
      landmark,
      locality,
      city,
      state,
      pincode,
      lat,
      lng,
      address1,
      address2,
      receiverMobileNumber,
      receiverName);

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      __$$AddressImplCopyWithImpl<_$AddressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressImplToJson(
      this,
    );
  }
}

abstract class _Address implements Address {
  factory _Address(
      {@JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
      required final String id,
      required final String customerId,
      final String? branchId,
      required final List<AddressType> type,
      required final String name,
      final String? email,
      required final String mobile,
      final String? landmark,
      final String? locality,
      required final String city,
      required final String state,
      required final String pincode,
      final String? lat,
      final String? lng,
      final String? address1,
      final String? address2,
      final String? receiverMobileNumber,
      final String? receiverName}) = _$AddressImpl;

  factory _Address.fromJson(Map<String, dynamic> json) = _$AddressImpl.fromJson;

  @override
  @JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
  String get id;
  @override
  String get customerId;
  @override
  String? get branchId;
  @override
  List<AddressType> get type;
  @override
  String get name;
  @override
  String? get email;
  @override
  String get mobile;
  @override
  String? get landmark;
  @override
  String? get locality;
  @override
  String get city;
  @override
  String get state;
  @override
  String get pincode;
  @override
  String? get lat;
  @override
  String? get lng;
  @override
  String? get address1;
  @override
  String? get address2;
  @override
  String? get receiverMobileNumber;
  @override
  String? get receiverName;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
