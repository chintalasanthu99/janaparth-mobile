class ApiResponseModel<T> {
  ApiResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  final bool success;

  final String message;

  final T data;

  final int? timestamp;

  factory ApiResponseModel.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic json) fromJsonT,
      ) {
    return ApiResponseModel<T>(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: fromJsonT(json['data']),
      timestamp:
      json['timestamp'] as int?,
    );
  }
}