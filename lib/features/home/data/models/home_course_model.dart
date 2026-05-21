class HomeCourseModel {

  const HomeCourseModel({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.description,
    required this.categoryId,
    required this.type,
    required this.categoryName,
    required this.categoryIconUrl,
    required this.price,
    required this.thumbnailUrl,
    required this.bannerUrl,
    required this.isPurchased,
    required this.isFree,
    required this.instructorName,
    required this.rating,
    required this.totalRatings,
    required this.totalStudents,
    required this.totalVideos,
    required this.totalTests,
    required this.totalPdfResources,
    required this.durationInMinutes,
    required this.isFeatured,
    required this.seoSlug,
  });

  final String id;

  final String title;

  final String shortDescription;

  final String description;

  final String categoryId;

  final String? categoryName;

  final String? type;

  final String? categoryIconUrl;

  final double price;

  final String thumbnailUrl;

  final String? bannerUrl;

  final bool isPurchased;

  final bool isFree;

  final String instructorName;

  final double rating;

  final int totalRatings;

  final int totalStudents;

  final int totalVideos;

  final int totalTests;

  final int totalPdfResources;

  final int durationInMinutes;

  final bool isFeatured;

  final String seoSlug;

  factory HomeCourseModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return HomeCourseModel(

      id:
      json['id']?.toString() ?? '',

      title:
      json['title']?.toString() ?? '',

      shortDescription:
      json['shortDescription']
          ?.toString() ??
          '',

      description:
      json['description']
          ?.toString() ??
          '',

      categoryId:
      json['categoryId']
          ?.toString() ??
          '',

      categoryName:
      json['categoryName']
          ?.toString(),

      type:
      json['type']
          ?.toString(),

      categoryIconUrl:
      json['categoryIconUrl']
          ?.toString(),

      price:
      (json['price'] as num?)
          ?.toDouble() ??
          0,

      thumbnailUrl:
      json['thumbnailUrl']
          ?.toString() ??
          '',

      bannerUrl:
      json['bannerUrl']
          ?.toString(),

      isPurchased:
      json['isPurchased']
      as bool? ??
          false,

      isFree:
      json['isFree']
      as bool? ??
          false,

      instructorName:
      json['instructorName']
          ?.toString() ??
          '',

      rating:
      (json['rating'] as num?)
          ?.toDouble() ??
          0,

      totalRatings:
      (json['totalRatings'] as num?)
          ?.toInt() ??
          0,

      totalStudents:
      (json['totalStudents'] as num?)
          ?.toInt() ??
          0,

      totalVideos:
      (json['totalVideos'] as num?)
          ?.toInt() ??
          0,

      totalTests:
      (json['totalTests'] as num?)
          ?.toInt() ??
          0,

      totalPdfResources:
      (json['totalPdfResources']
      as num?)
          ?.toInt() ??
          0,

      durationInMinutes:
      (json['durationInMinutes']
      as num?)
          ?.toInt() ??
          0,

      isFeatured:
      json['isFeatured']
      as bool? ??
          false,

      seoSlug:
      json['seoSlug']
          ?.toString() ??
          '',
    );
  }
}