class AuthResponseModel {
  AuthResponseModel({
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
  });

  final String accessToken;
  final String refreshToken;
  final String userId;

  factory AuthResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    final Map<String, dynamic> data =
    json['data'];

    return AuthResponseModel(
      accessToken:
      data['accessToken'] as String,
      refreshToken:
      data['refreshToken'] as String,
      userId:
      data['userId'] as String,
    );
  }
}