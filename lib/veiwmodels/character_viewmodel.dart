import 'dart:async';

import 'package:flutter_riverpod/legacy.dart';
import 'package:rick_and_morty/models/character/character_model.dart';
import 'package:rick_and_morty/models/character_response/character_response_model.dart';
import 'package:rick_and_morty/services/character_repository.dart';
import 'package:rick_and_morty/utils/enums.dart';
import 'package:rxdart/rxdart.dart';

import 'character_state.dart';

final characterViewmodelProvider =
    StateNotifierProvider<CharacterViewmodel, CharacterState>((ref) {
      final repository = ref.watch(characterRepositoryProvider);
      return CharacterViewmodel(repository: repository);
    });

class CharacterViewmodel extends StateNotifier<CharacterState> {
  final CharacterRepository repository;
  final _searchSubject = BehaviorSubject<String>();
  late final StreamSubscription _subscription;

  CharacterViewmodel({required this.repository})
    : super(CharacterState.init()) {
    getCharacters();

    _subscription = _searchSubject
        .debounceTime(const Duration(milliseconds: 300))
        .distinct()
        .switchMap((query) {
          if (query.isEmpty) {
            return Stream.value(null);
          }

          state = CharacterState.loadingSearchCharacter(
            characterData: state.characterData,
            species: state.species,
          );

          return Stream.fromFuture(repository.getCharacters(name: query));
        })
        .listen(
          (result) {
            if (result != null) {
              state = CharacterState.successSearchCharacter(
                characterData: state.characterData,
                species: state.species,
                searchedCharacter: result,
              );
            }
          },
          onError: (e) {
            state = CharacterState.failedSearchCharacter(
              message: e.toString(),
              characterData: state.characterData,
              species: state.species,
              searchedCharacter: null,
            );
          },
        );
  }

  /// GET LIST CHARACTER
  Future<void> getCharacters({CharacterSpecies? species}) async {
    try {
      state = CharacterState.loadingGetCharacter(
        species: species,
        characterData: state.characterData,
      );

      var result = await repository.getCharacters(species: species?.name);

      state = CharacterState.successGetCharacter(
        characterData: result,
        species: species,
      );
    } catch (e) {
      state = CharacterState.failedGetCharacter(
        message: e.toString(),
        characterData: state.characterData,
        species: state.species,
      );
    }
  }

  /// FILTER CHARACTER BY SPECIES
  Future<void> filterSpecies({required CharacterSpecies? species}) async {
    var updateSpecies = species;
    final currentSpecies = state.species;

    if (updateSpecies == currentSpecies) {
      updateSpecies = null;
    }

    await getCharacters(species: updateSpecies);
  }

  /// GET NEXT CHARACTER
  Future<void> getNextCharacter() async {
    try {
      if (state.maybeWhen(
        loadingGetNextCharacter: (_, _, _) => true,
        orElse: () => false,
      )) {
        return;
      }

      if (state.characterData?.info?.next == null) return;

      state = CharacterState.loadingGetNextCharacter(
        characterData: state.characterData,
        species: state.species,
      );

      final nextPage = state.characterData?.info?.next;

      var currentCharacter = List<CharacterModel>.from(
        state.characterData?.results ?? [],
      );

      final newData = await repository.getCharacters(
        page: nextPage,
        species: state.species?.name,
      );

      currentCharacter.addAll(newData?.results ?? []);

      state = CharacterState.successGetNextCharacter(
        characterData: CharacterResponseModel(
          info: newData?.info,
          results: currentCharacter,
        ),
        species: state.species,
      );
    } catch (e) {
      state = CharacterState.failedGetNextCharacter(
        message: e.toString(),
        characterData: state.characterData,
        species: state.species,
      );
    }
  }

  /// SEARCH CHARACTER BY NAME
  void searchCharacterByName(String name) {
    _searchSubject.add(name);
  }

  /// RESET SEARCH CHARACTER
  void resetSearchCharacter() {
    state = CharacterState.resetSearchCharacter(
      characterData: state.characterData,
      species: state.species,
      searchedCharacter: null,
    );
  }

  /// PAGINATION SEARCH CHARACTER
  Future<void> getNextSearchCharacter({required String name}) async {
    try {
      if (state.maybeWhen(
        loadingNextSearchCharacter: (_, _, _) => true,
        orElse: () => false,
      )) {
        return;
      }

      if (state.searchedCharacter?.info?.next == null) return;

      state = CharacterState.loadingNextSearchCharacter(
        characterData: state.characterData,
        species: state.species,
        searchedCharacter: state.searchedCharacter,
      );

      final nextPage = state.searchedCharacter?.info?.next;

      var currentCharacter = List<CharacterModel>.from(
        state.searchedCharacter?.results ?? [],
      );

      final newData = await repository.getCharacters(
        page: nextPage,
        name: name,
      );

      final ids = currentCharacter.map((e) => e.id).toSet();

      final filterNewData = newData?.results
          ?.where((e) => !ids.contains(e.id))
          .toList();

      currentCharacter.addAll(filterNewData ?? []);

      state = CharacterState.successNextSearchCharacter(
        characterData: state.characterData,
        species: state.species,
        searchedCharacter: CharacterResponseModel(
          info: newData?.info,
          results: currentCharacter,
        ),
      );
    } catch (e) {
      state = CharacterState.failedNextSearchCharacter(
        message: e.toString(),
        characterData: state.characterData,
        species: state.species,
        searchedCharacter: state.searchedCharacter,
      );
    }
  }

  @override
  void dispose() async {
    _searchSubject.close();
    _subscription.cancel();
    super.dispose();
  }
}
