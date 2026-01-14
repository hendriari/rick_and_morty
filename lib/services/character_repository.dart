import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:rick_and_morty/models/character_response/character_response_model.dart';
import 'package:rick_and_morty/services/graphql_config.dart';

final characterRepositoryProvider = Provider<CharacterRepository>(
  (ref) => CharacterRepositoryImpl(GraphqlConfig()),
);

abstract class CharacterRepository {
  Future<CharacterResponseModel?> getCharacters({
    String? species,
    int? page,
    String? name,
  });
}

class CharacterRepositoryImpl extends CharacterRepository {
  final GraphqlConfig _graphqlConfig;

  CharacterRepositoryImpl(this._graphqlConfig);

  @override
  Future<CharacterResponseModel?> getCharacters({
    String? species,
    int? page,
    String? name,
  }) async {
    try {
      final Map<String, dynamic> filter = {};

      if (species != null && species.isNotEmpty) {
        filter["species"] = species;
      }

      if (name != null && name.isNotEmpty) {
        filter["name"] = name;
      }

      QueryResult result = await _graphqlConfig.clientToQuery.query(
        QueryOptions(
          document: gql("""
        query GetCharacters(\$filter: FilterCharacter, \$page: Int){
          characters(filter: \$filter, page: \$page){
            info{
              pages
              next
              prev
            }
            results{
              id
              name
              image
              status
              species
              gender
              location{
                id
                name
                type
                dimension
                created
              }
              episode{
                id
                name
                air_date
                episode
                created
              }
              created
            }
          }
        }
        """),
          variables: {"filter": filter.isEmpty ? null : filter, "page": page},
        ),
      );

      if (result.hasException) {
        throw Exception(result.exception);
      }

      final data = CharacterResponseModel.fromJson(result.data?["characters"]);

      return data;
    } catch (e) {
      throw Exception(e);
    }
  }
}
