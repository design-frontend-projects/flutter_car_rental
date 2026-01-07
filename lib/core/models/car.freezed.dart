// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Car _$CarFromJson(Map<String, dynamic> json) {
  return _Car.fromJson(json);
}

/// @nodoc
mixin _$Car {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'make_id')
  String? get makeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'model_id')
  String? get modelId => throw _privateConstructorUsedError;
  @JsonKey(name: 'showroom_id')
  String? get showroomId => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  int get mileage => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sold')
  bool get isSold => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  Map<String, dynamic>? get features => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_url')
  String? get imageUrl => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;

  /// Serializes this Car to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Car
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CarCopyWith<Car> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarCopyWith<$Res> {
  factory $CarCopyWith(Car value, $Res Function(Car) then) =
      _$CarCopyWithImpl<$Res, Car>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'make_id') String? makeId,
    @JsonKey(name: 'model_id') String? modelId,
    @JsonKey(name: 'showroom_id') String? showroomId,
    double price,
    int year,
    int mileage,
    @JsonKey(name: 'is_sold') bool isSold,
    String? description,
    Map<String, dynamic>? features,
    @JsonKey(name: 'image_url') String? imageUrl,
    List<String>? images,
  });
}

/// @nodoc
class _$CarCopyWithImpl<$Res, $Val extends Car> implements $CarCopyWith<$Res> {
  _$CarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Car
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? makeId = freezed,
    Object? modelId = freezed,
    Object? showroomId = freezed,
    Object? price = null,
    Object? year = null,
    Object? mileage = null,
    Object? isSold = null,
    Object? description = freezed,
    Object? features = freezed,
    Object? imageUrl = freezed,
    Object? images = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            makeId: freezed == makeId
                ? _value.makeId
                : makeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            showroomId: freezed == showroomId
                ? _value.showroomId
                : showroomId // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            year: null == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as int,
            mileage: null == mileage
                ? _value.mileage
                : mileage // ignore: cast_nullable_to_non_nullable
                      as int,
            isSold: null == isSold
                ? _value.isSold
                : isSold // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            features: freezed == features
                ? _value.features
                : features // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            images: freezed == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CarImplCopyWith<$Res> implements $CarCopyWith<$Res> {
  factory _$$CarImplCopyWith(_$CarImpl value, $Res Function(_$CarImpl) then) =
      __$$CarImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'make_id') String? makeId,
    @JsonKey(name: 'model_id') String? modelId,
    @JsonKey(name: 'showroom_id') String? showroomId,
    double price,
    int year,
    int mileage,
    @JsonKey(name: 'is_sold') bool isSold,
    String? description,
    Map<String, dynamic>? features,
    @JsonKey(name: 'image_url') String? imageUrl,
    List<String>? images,
  });
}

/// @nodoc
class __$$CarImplCopyWithImpl<$Res> extends _$CarCopyWithImpl<$Res, _$CarImpl>
    implements _$$CarImplCopyWith<$Res> {
  __$$CarImplCopyWithImpl(_$CarImpl _value, $Res Function(_$CarImpl) _then)
    : super(_value, _then);

  /// Create a copy of Car
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? makeId = freezed,
    Object? modelId = freezed,
    Object? showroomId = freezed,
    Object? price = null,
    Object? year = null,
    Object? mileage = null,
    Object? isSold = null,
    Object? description = freezed,
    Object? features = freezed,
    Object? imageUrl = freezed,
    Object? images = freezed,
  }) {
    return _then(
      _$CarImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        makeId: freezed == makeId
            ? _value.makeId
            : makeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        showroomId: freezed == showroomId
            ? _value.showroomId
            : showroomId // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int,
        mileage: null == mileage
            ? _value.mileage
            : mileage // ignore: cast_nullable_to_non_nullable
                  as int,
        isSold: null == isSold
            ? _value.isSold
            : isSold // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        features: freezed == features
            ? _value._features
            : features // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        images: freezed == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CarImpl implements _Car {
  const _$CarImpl({
    required this.id,
    @JsonKey(name: 'make_id') this.makeId,
    @JsonKey(name: 'model_id') this.modelId,
    @JsonKey(name: 'showroom_id') this.showroomId,
    required this.price,
    required this.year,
    required this.mileage,
    @JsonKey(name: 'is_sold') this.isSold = false,
    this.description,
    final Map<String, dynamic>? features,
    @JsonKey(name: 'image_url') this.imageUrl,
    final List<String>? images,
  }) : _features = features,
       _images = images;

  factory _$CarImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'make_id')
  final String? makeId;
  @override
  @JsonKey(name: 'model_id')
  final String? modelId;
  @override
  @JsonKey(name: 'showroom_id')
  final String? showroomId;
  @override
  final double price;
  @override
  final int year;
  @override
  final int mileage;
  @override
  @JsonKey(name: 'is_sold')
  final bool isSold;
  @override
  final String? description;
  final Map<String, dynamic>? _features;
  @override
  Map<String, dynamic>? get features {
    final value = _features;
    if (value == null) return null;
    if (_features is EqualUnmodifiableMapView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  final List<String>? _images;
  @override
  List<String>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Car(id: $id, makeId: $makeId, modelId: $modelId, showroomId: $showroomId, price: $price, year: $year, mileage: $mileage, isSold: $isSold, description: $description, features: $features, imageUrl: $imageUrl, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.makeId, makeId) || other.makeId == makeId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.showroomId, showroomId) ||
                other.showroomId == showroomId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.mileage, mileage) || other.mileage == mileage) &&
            (identical(other.isSold, isSold) || other.isSold == isSold) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._features, _features) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    makeId,
    modelId,
    showroomId,
    price,
    year,
    mileage,
    isSold,
    description,
    const DeepCollectionEquality().hash(_features),
    imageUrl,
    const DeepCollectionEquality().hash(_images),
  );

  /// Create a copy of Car
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CarImplCopyWith<_$CarImpl> get copyWith =>
      __$$CarImplCopyWithImpl<_$CarImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarImplToJson(this);
  }
}

abstract class _Car implements Car {
  const factory _Car({
    required final String id,
    @JsonKey(name: 'make_id') final String? makeId,
    @JsonKey(name: 'model_id') final String? modelId,
    @JsonKey(name: 'showroom_id') final String? showroomId,
    required final double price,
    required final int year,
    required final int mileage,
    @JsonKey(name: 'is_sold') final bool isSold,
    final String? description,
    final Map<String, dynamic>? features,
    @JsonKey(name: 'image_url') final String? imageUrl,
    final List<String>? images,
  }) = _$CarImpl;

  factory _Car.fromJson(Map<String, dynamic> json) = _$CarImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'make_id')
  String? get makeId;
  @override
  @JsonKey(name: 'model_id')
  String? get modelId;
  @override
  @JsonKey(name: 'showroom_id')
  String? get showroomId;
  @override
  double get price;
  @override
  int get year;
  @override
  int get mileage;
  @override
  @JsonKey(name: 'is_sold')
  bool get isSold;
  @override
  String? get description;
  @override
  Map<String, dynamic>? get features;
  @override
  @JsonKey(name: 'image_url')
  String? get imageUrl;
  @override
  List<String>? get images;

  /// Create a copy of Car
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CarImplCopyWith<_$CarImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
