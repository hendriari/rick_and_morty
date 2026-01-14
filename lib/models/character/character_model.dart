import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rick_and_morty/models/character_episode/character_episode_model.dart';
import 'package:rick_and_morty/models/character_location/character_location_model.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
abstract class CharacterModel with _$CharacterModel {
  factory CharacterModel({
    final String? id,
    final String? name,
    final String? image,
    final String? status,
    final String? species,
    final String? gender,
    final String? created,
    final CharacterLocationModel? location,
    final List<CharacterEpisodeModel>? episode,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);
}
