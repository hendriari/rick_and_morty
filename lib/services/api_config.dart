class ApiConfig {
  static final ApiConfig _instance = ApiConfig._internal();

  factory ApiConfig() {
    return _instance;
  }

  ApiConfig._internal();

  static final String baseUrl = 'https://rickandmortyapi.com/graphql';
}
