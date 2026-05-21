class MyCourseModel {

  const MyCourseModel({
    required this.courseId,
    required this.courseTitle,
    required this.thumbnailUrl,
    required this.amount,
    required this.purchasedAt,
    required this.expiryAt,
  });

  final String courseId;

  final String courseTitle;

  final String thumbnailUrl;

  final double amount;

  final DateTime? purchasedAt;

  final DateTime? expiryAt;

  factory MyCourseModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return MyCourseModel(
      courseId:
          json['courseId']
              ?.toString() ??
          '',

      courseTitle:
          json['courseTitle']
              ?.toString() ??
          '',

      thumbnailUrl:
          json['thumbnailUrl']
              ?.toString() ??
          '',

      amount:
          (json['amount'] as num?)
              ?.toDouble() ??
          0,

      purchasedAt:
          json['purchasedAt'] != null
              ? DateTime.parse(
                  json['purchasedAt'],
                )
              : null,

      expiryAt:
          json['expiryAt'] != null
              ? DateTime.parse(
                  json['expiryAt'],
                )
              : null,
    );
  }
}