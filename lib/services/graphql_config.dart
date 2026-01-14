import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:rick_and_morty/services/api_config.dart';

class GraphqlConfig {
  static final GraphqlConfig _instance = GraphqlConfig._internal();

  factory GraphqlConfig() {
    return _instance;
  }

  GraphqlConfig._internal();

  static final HttpLink httpLink = HttpLink(ApiConfig.baseUrl);

  GraphQLClient clientToQuery = GraphQLClient(
    link: httpLink,
    queryRequestTimeout: const Duration(seconds: 10),
    cache: GraphQLCache(store: HiveStore()),
  );
}
