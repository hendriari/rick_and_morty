import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rick_and_morty/models/character_response/character_response_model.dart';
import 'package:rick_and_morty/utils/enums.dart';

part 'character_state.freezed.dart';

@freezed
abstract class CharacterState with _$CharacterState {
  factory CharacterState.init({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _Init;

  factory CharacterState.loadingGetCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _LoadingGetCharacter;

  factory CharacterState.successGetCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _SuccessGetCharacter;

  factory CharacterState.failedGetCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
    required String message,
  }) = _FailedGetCharacter;

  factory CharacterState.loadingGetNextCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _LoadingGetNextCharacter;

  factory CharacterState.successGetNextCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _SuccessGetNextCharacter;

  factory CharacterState.failedGetNextCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
    required String message,
  }) = _FailedGetNextCharacter;

  factory CharacterState.loadingSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _LoadingSearchCharacter;

  factory CharacterState.successSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _SuccessSearchCharacter;

  factory CharacterState.resetSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _ResetSearchCharacter;

  factory CharacterState.failedSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
    required String message,
  }) = _FailedSearchCharacter;

  factory CharacterState.loadingNextSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _LoadingNextSearchCharacter;

  factory CharacterState.successNextSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
  }) = _SuccessNextSearchCharacter;

  factory CharacterState.failedNextSearchCharacter({
    @Default(null) CharacterResponseModel? characterData,
    @Default(null) CharacterResponseModel? searchedCharacter,
    @Default(null) CharacterSpecies? species,
    required String message,
  }) = _FailedNextSearchCharacter;
}
