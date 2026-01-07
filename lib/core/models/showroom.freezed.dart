// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'showroom.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Showroom _$ShowroomFromJson(Map<String, dynamic> json) {
  return _Showroom.fromJson(json);
}

/// @nodoc
mixin _$Showroom {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'contact_info')
  String? get contactInfo => throw _privateConstructorUsedError;
  @JsonKey(name: 'car_ids')
  List<String>? get carIds => throw _privateConstructorUsedError;

  /// Serializes this Showroom to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Showroom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShowroomCopyWith<Showroom> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShowroomCopyWith<$Res> {
  factory $ShowroomCopyWith(Showroom value, $Res Function(Showroom) then) =
      _$ShowroomCopyWithImpl<$Res, Showroom>;
  @useResult
  $Res call({
    String id,
    String name,
    String? location,
    @JsonKey(name: 'contact_info') String? contactInfo,
    @JsonKey(name: 'car_ids') List<String>? carIds,
  });
}

/// @nodoc
class _$ShowroomCopyWithImpl<$Res, $Val extends Showroom>
    implements $ShowroomCopyWith<$Res> {
  _$ShowroomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Showroom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = freezed,
    Object? contactInfo = freezed,
    Object? carIds = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            contactInfo: freezed == contactInfo
                ? _value.contactInfo
                : contactInfo // ignore: cast_nullable_to_non_nullable
                      as String?,
            carIds: freezed == carIds
                ? _value.carIds
                : carIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShowroomImplCopyWith<$Res>
    implements $ShowroomCopyWith<$Res> {
  factory _$$ShowroomImplCopyWith(
    _$ShowroomImpl value,
    $Res Function(_$ShowroomImpl) then,
  ) = __$$ShowroomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? location,
    @JsonKey(name: 'contact_info') String? contactInfo,
    @JsonKey(name: 'car_ids') List<String>? carIds,
  });
}

/// @nodoc
class __$$ShowroomImplCopyWithImpl<$Res>
    extends _$ShowroomCopyWithImpl<$Res, _$ShowroomImpl>
    implements _$$ShowroomImplCopyWith<$Res> {
  __$$ShowroomImplCopyWithImpl(
    _$ShowroomImpl _value,
    $Res Function(_$ShowroomImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Showroom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = freezed,
    Object? contactInfo = freezed,
    Object? carIds = freezed,
  }) {
    return _then(
      _$ShowroomImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        contactInfo: freezed == contactInfo
            ? _value.contactInfo
            : contactInfo // ignore: cast_nullable_to_non_nullable
                  as String?,
        carIds: freezed == carIds
            ? _value._carIds
            : carIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShowroomImpl implements _Showroom {
  const _$ShowroomImpl({
    required this.id,
    required this.name,
    this.location,
    @JsonKey(name: 'contact_info') this.contactInfo,
    @JsonKey(name: 'car_ids') final List<String>? carIds,
  }) : _carIds = carIds;

  factory _$ShowroomImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShowroomImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? location;
  @override
  @JsonKey(name: 'contact_info')
  final String? contactInfo;
  final List<String>? _carIds;
  @override
  @JsonKey(name: 'car_ids')
  List<String>? get carIds {
    final value = _carIds;
    if (value == null) return null;
    if (_carIds is EqualUnmodifiableListView) return _carIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Showroom(id: $id, name: $name, location: $location, contactInfo: $contactInfo, carIds: $carIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShowroomImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.contactInfo, contactInfo) ||
                other.contactInfo == contactInfo) &&
            const DeepCollectionEquality().equals(other._carIds, _carIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    location,
    contactInfo,
    const DeepCollectionEquality().hash(_carIds),
  );

  /// Create a copy of Showroom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShowroomImplCopyWith<_$ShowroomImpl> get copyWith =>
      __$$ShowroomImplCopyWithImpl<_$ShowroomImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShowroomImplToJson(this);
  }
}

abstract class _Showroom implements Showroom {
  const factory _Showroom({
    required final String id,
    required final String name,
    final String? location,
    @JsonKey(name: 'contact_info') final String? contactInfo,
    @JsonKey(name: 'car_ids') final List<String>? carIds,
  }) = _$ShowroomImpl;

  factory _Showroom.fromJson(Map<String, dynamic> json) =
      _$ShowroomImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get location;
  @override
  @JsonKey(name: 'contact_info')
  String? get contactInfo;
  @override
  @JsonKey(name: 'car_ids')
  List<String>? get carIds;

  /// Create a copy of Showroom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShowroomImplCopyWith<_$ShowroomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
