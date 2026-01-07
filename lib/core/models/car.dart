import 'package:freezed_annotation/freezed_annotation.dart';

part 'car.g.dart';
part 'car.freezed.dart';

@freezed
class Car with _$Car {
  const factory Car({
    required String id,
    @JsonKey(name: 'make_id') String? makeId,
    @JsonKey(name: 'model_id') String? modelId,
    @JsonKey(name: 'showroom_id') String? showroomId,
    required double price,
    required int year,
    required int mileage,
    @JsonKey(name: 'is_sold') @Default(false) bool isSold,
    String? description,
    Map<String, dynamic>? features,
    @JsonKey(name: 'image_url') String? imageUrl,
    List<String>? images,
    // Relationships can be nested objects if fetched with matching query
    // For now we keep it simple
  }) = _Car;

  factory Car.fromJson(Map<String, dynamic> json) => _$CarFromJson(json);
}
