class PaginatedResponseModel<T> {

  PaginatedResponseModel({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasNext,
    required this.pageSize,
  });

  final List<T> items;

  final int currentPage;

  final int totalPages;

  final int totalItems;

  final bool hasNext;

  final int pageSize;

  factory PaginatedResponseModel.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic json) fromJsonT,
      ) {

    final List<dynamic> data =
        json['items'] as List<dynamic>? ??
            [];

    final int currentPage =
        json['currentPage'] as int? ??
            0;

    final int totalPages =
        json['totalPages'] as int? ??
            0;

    return PaginatedResponseModel<T>(

      items:
      data
          .map(
            (e) => fromJsonT(e),
      )
          .toList(),

      currentPage: currentPage,

      totalPages: totalPages,

      totalItems:
      json['totalItems'] as int? ??
          0,

      pageSize:
      json['pageSize'] as int? ??
          0,

      hasNext:
      currentPage <
          (totalPages - 1),
    );
  }

  @override
  String toString() {

    return '''
PaginatedResponseModel(
  items: ${items.length},
  currentPage: $currentPage,
  totalPages: $totalPages,
  totalItems: $totalItems,
  hasNext: $hasNext,
)
''';
  }
}