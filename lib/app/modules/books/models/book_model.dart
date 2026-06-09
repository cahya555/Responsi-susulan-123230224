class BookModel {
  int? number;
  String? title;
  String? originalTitle;
  String? releaseDate;
  String? description;
  String? cover;

  BookModel({
    this.number,
    this.title,
    this.originalTitle,
    this.releaseDate,
    this.description,
    this.cover,
  });

  factory BookModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return BookModel(
      number: json['number'],
      title: json['title'],
      originalTitle: json['originalTitle'],
      releaseDate: json['releaseDate'],
      description: json['description'],
      cover: json['cover'],
    );
  }
}
