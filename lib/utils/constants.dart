class Constants {
  static final Constants _instance = Constants._internal();

  factory Constants() {
    return _instance;
  }

  Constants._internal();

  static const imagePlaceholder =
      'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
  static const rickAndMortyBg =
      'assets/images/rick_and_morty_bg.jpg';

  static const mortyDanceAnimation = 'assets/animation/morty_dance.json';
  static const rickAnimation = 'assets/animation/rick.json';
  static const rickLoadingAnimation = 'assets/animation/rick_morty_loading.riv';
}
