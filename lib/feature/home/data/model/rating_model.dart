/*
"rating": {
      "rate": 3.9,
      "count": 120
    }
*/

class RatingModel {
  final num rate;
  final num count;

  RatingModel({required this.rate, required this.count});
  Map<String, dynamic> toMap() {
    return {
      "rate": this.rate,
      "count": this.count,
    };
  }

  factory RatingModel.fromMap(Map<String, dynamic> map) {
    return RatingModel(rate: map["rate"], count: map["count"]);
  }
}