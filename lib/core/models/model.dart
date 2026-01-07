import 'package:freezed_annotation/freezed_annotation.dart';

part 'model.g.dart';
part 'model.freezed.dart';

@freezed
class CarModel with _$CarModel {
  const factory CarModel({
    required String id,
    required String name,
    @JsonKey(name: 'make_id') String? makeId,
    int? year,
  }) = _CarModel;

  factory CarModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelFromJson(json);
}
