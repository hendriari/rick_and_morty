import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_episode_model.freezed.dart';
part 'character_episode_model.g.dart';

@freezed
abstract class CharacterEpisodeModel with _$CharacterEpisodeModel {
  factory CharacterEpisodeModel({
    final String? id,
    final String? name,
    final String? airDate,
    final String? episode,
    final String? created,
  }) = _CharacterEpisodeModel;

  factory CharacterEpisodeModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterEpisodeModelFromJson(json);
}
