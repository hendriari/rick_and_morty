// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterResponseModel _$CharacterResponseModelFromJson(
  Map<String, dynamic> json,
) => _CharacterResponseModel(
  info: json['info'] == null
      ? null
      : InfoModel.fromJson(json['info'] as Map<String, dynamic>),
  results: (json['results'] as List<dynamic>?)
      ?.map((e) => CharacterModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CharacterResponseModelToJson(
  _CharacterResponseModel instance,
) => <String, dynamic>{
  'info': instance.info?.toJson(),
  'results': instance.results?.map((e) => e.toJson()).toList(),
};
