// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'make.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Make _$MakeFromJson(Map<String, dynamic> json) {
  return _Make.fromJson(json);
}

/// @nodoc
mixin _$Make {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'logo_url')
  String? get logoUrl => throw _privateConstructorUsedError;

  /// Serializes this Make to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Make
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MakeCopyWith<Make> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MakeCopyWith<$Res> {
  factory $MakeCopyWith(Make value, $Res Function(Make) then) =
      _$MakeCopyWithImpl<$Res, Make>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'logo_url') String? logoUrl,
  });
}

/// @nodoc
class _$MakeCopyWithImpl<$Res, $Val extends Make>
    implements $MakeCopyWith<$Res> {
  _$MakeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Make
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? logoUrl = freezed,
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
            logoUrl: freezed == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MakeImplCopyWith<$Res> implements $MakeCopyWith<$Res> {
  factory _$$MakeImplCopyWith(
    _$MakeImpl value,
    $Res Function(_$MakeImpl) then,
  ) = __$$MakeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'logo_url') String? logoUrl,
  });
}

/// @nodoc
class __$$MakeImplCopyWithImpl<$Res>
    extends _$MakeCopyWithImpl<$Res, _$MakeImpl>
    implements _$$MakeImplCopyWith<$Res> {
  __$$MakeImplCopyWithImpl(_$MakeImpl _value, $Res Function(_$MakeImpl) _then)
    : super(_value, _then);

  /// Create a copy of Make
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? logoUrl = freezed,
  }) {
    return _then(
      _$MakeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MakeImpl implements _Make {
  const _$MakeImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'logo_url') this.logoUrl,
  });

  factory _$MakeImpl.fromJson(Map<String, dynamic> json) =>
      _$$MakeImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'logo_url')
  final String? logoUrl;

  @override
  String toString() {
    return 'Make(id: $id, name: $name, logoUrl: $logoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MakeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, logoUrl);

  /// Create a copy of Make
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MakeImplCopyWith<_$MakeImpl> get copyWith =>
      __$$MakeImplCopyWithImpl<_$MakeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MakeImplToJson(this);
  }
}

abstract class _Make implements Make {
  const factory _Make({
    required final String id,
    required final String name,
    @JsonKey(name: 'logo_url') final String? logoUrl,
  }) = _$MakeImpl;

  factory _Make.fromJson(Map<String, dynamic> json) = _$MakeImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'logo_url')
  String? get logoUrl;

  /// Create a copy of Make
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MakeImplCopyWith<_$MakeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
