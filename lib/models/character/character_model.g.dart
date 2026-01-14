// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    _CharacterModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      status: json['status'] as String?,
      species: json['species'] as String?,
      gender: json['gender'] as String?,
      created: json['created'] as String?,
      location: json['location'] == null
          ? null
          : CharacterLocationModel.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      episode: (json['episode'] as List<dynamic>?)
          ?.map(
            (e) => CharacterEpisodeModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$CharacterModelToJson(_CharacterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'status': instance.status,
      'species': instance.species,
      'gender': instance.gender,
      'created': instance.created,
      'location': instance.location?.toJson(),
      'episode': instance.episode?.map((e) => e.toJson()).toList(),
    };
