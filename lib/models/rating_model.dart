class RatingModel {
  final double rate;
  final int count;
  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(jsonData) {
    return RatingModel(
      count: jsonData['count'] as int,
      rate: (jsonData['rate'] as num).toDouble(),
    );
  }
}
