class Review {
  final num rating;
  final String comment;
  final DateTime date;
  final String reviewerName;
  final String reviewerEmail;

  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  /// Named constructor — NOT a factory
  Review.fromJson(Map<String, dynamic> json)
      : rating = json["rating"],
        comment = json["comment"],
        date = DateTime.parse(json["date"]),
        reviewerName = json["reviewerName"],
        reviewerEmail = json["reviewerEmail"];

  Map<String, dynamic> toJson() => {
        "rating": rating,
        "comment": comment,
        "date": date.toIso8601String(),
        "reviewerName": reviewerName,
        "reviewerEmail": reviewerEmail,
      };
}
