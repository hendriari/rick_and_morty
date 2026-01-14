// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_episode_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterEpisodeModel _$CharacterEpisodeModelFromJson(
  Map<String, dynamic> json,
) => _CharacterEpisodeModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  airDate: json['air_date'] as String?,
  episode: json['episode'] as String?,
  created: json['created'] as String?,
);

Map<String, dynamic> _$CharacterEpisodeModelToJson(
  _CharacterEpisodeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'air_date': instance.airDate,
  'episode': instance.episode,
  'created': instance.created,
};
