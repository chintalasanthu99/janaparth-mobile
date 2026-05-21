class CourseQueryParams {
  const CourseQueryParams({
    this.page = 0,
    this.size = 10,
    this.search,
    this.categoryId,
    this.isFree,
    this.type,
  });

  final int page;

  final int size;

  final String? search;

  final String? categoryId;

  final bool? isFree;

  final String? type;

  Map<String, dynamic> toQuery() {
    return {
      'page': page,
      'size': size,
      if (search != null)
        'search': search,
      if (categoryId != null)
        'categoryId': categoryId,
      if (isFree != null)
        'isFree': isFree,
      if (type != null)
        'type': type,
    };
  }
}