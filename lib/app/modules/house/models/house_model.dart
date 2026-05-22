class HouseModel {
  String? house;
  String? founder;
  String? emoji;

  HouseModel({
    this.house,
    this.founder,
    this.emoji,
  });

  factory HouseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return HouseModel(
      house: json['house'],
      founder: json['founder'],
      emoji: json['emoji'],
    );
  }
}
