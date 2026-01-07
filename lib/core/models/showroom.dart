import 'package:freezed_annotation/freezed_annotation.dart';

part 'showroom.g.dart';
part 'showroom.freezed.dart';

@freezed
class Showroom with _$Showroom {
  const factory Showroom({
    required String id,
    required String name,
    String? location,
    @JsonKey(name: 'contact_info') String? contactInfo,
    @JsonKey(name: 'car_ids') List<String>? carIds,
  }) = _Showroom;

  factory Showroom.fromJson(Map<String, dynamic> json) =>
      _$ShowroomFromJson(json);
}
