class Constants {
  static final Constants _instance = Constants._internal();

  factory Constants() {
    return _instance;
  }

  Constants._internal();

  static const imagePlaceholder =
      'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
}
