// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterLocationModel _$CharacterLocationModelFromJson(
  Map<String, dynamic> json,
) => _CharacterLocationModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  type: json['type'] as String?,
  dimension: json['dimension'] as String?,
  created: json['created'] as String?,
);

Map<String, dynamic> _$CharacterLocationModelToJson(
  _CharacterLocationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'dimension': instance.dimension,
  'created': instance.created,
};
