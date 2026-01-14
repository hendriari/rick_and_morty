import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_location_model.freezed.dart';
part 'character_location_model.g.dart';

@freezed
abstract class CharacterLocationModel with _$CharacterLocationModel {
  factory CharacterLocationModel({
    final String? id,
    final String? name,
    final String? type,
    final String? dimension,
    final String? created,
  }) = _CharacterLocationModel;

  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterLocationModelFromJson(json);
}
