// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CarImpl _$$CarImplFromJson(Map<String, dynamic> json) => _$CarImpl(
  id: json['id'] as String,
  makeId: json['make_id'] as String?,
  modelId: json['model_id'] as String?,
  showroomId: json['showroom_id'] as String?,
  price: (json['price'] as num).toDouble(),
  year: (json['year'] as num).toInt(),
  mileage: (json['mileage'] as num).toInt(),
  isSold: json['is_sold'] as bool? ?? false,
  description: json['description'] as String?,
  features: json['features'] as Map<String, dynamic>?,
  imageUrl: json['image_url'] as String?,
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$CarImplToJson(_$CarImpl instance) => <String, dynamic>{
  'id': instance.id,
  'make_id': instance.makeId,
  'model_id': instance.modelId,
  'showroom_id': instance.showroomId,
  'price': instance.price,
  'year': instance.year,
  'mileage': instance.mileage,
  'is_sold': instance.isSold,
  'description': instance.description,
  'features': instance.features,
  'image_url': instance.imageUrl,
  'images': instance.images,
};
