class CategoryModel {
  CategoryModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.totalCourses,
  });

  final String id;

  final String name;

  final String imageUrl;

  final int totalCourses;

  factory CategoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl:
      json['imageUrl'] as String,
      totalCourses:
      (json['totalCourses'] as num)
          .toInt(),
    );
  }
}