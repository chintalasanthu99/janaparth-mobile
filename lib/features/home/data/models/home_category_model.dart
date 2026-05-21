class HomeCategoryModel {
  final String id;

  final String name;

  final String seoSlug;

  final String? imageUrl;

  final String? description;

  final int? orderIndex;

  final bool isFeatured;

  const HomeCategoryModel({
    required this.id,
    required this.name,
    required this.seoSlug,
    required this.imageUrl,
    required this.description,
    required this.orderIndex,
    required this.isFeatured,
  });

  factory HomeCategoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return HomeCategoryModel(
      id: json['id'] ?? '',

      name: json['name'] ?? '',

      seoSlug: json['seoSlug'] ?? '',

      imageUrl: json['imageUrl'],

      description: json['description'],

      orderIndex: json['orderIndex'],

      isFeatured:
      json['isFeatured'] ?? false,
    );
  }
}