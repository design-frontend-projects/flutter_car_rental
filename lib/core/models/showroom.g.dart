// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'showroom.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShowroomImpl _$$ShowroomImplFromJson(Map<String, dynamic> json) =>
    _$ShowroomImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String?,
      contactInfo: json['contact_info'] as String?,
      carIds: (json['car_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$ShowroomImplToJson(_$ShowroomImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'contact_info': instance.contactInfo,
      'car_ids': instance.carIds,
    };
