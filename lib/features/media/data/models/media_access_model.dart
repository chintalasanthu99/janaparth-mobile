class MediaAccessModel {

  const MediaAccessModel({
    required this.url,
    required this.expiresAt,
  });

  final String url;

  final int expiresAt;

  factory MediaAccessModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return MediaAccessModel(
      url:
          json['url']
              ?.toString() ??
          '',

      expiresAt:
          (json['expiresAt']
                  as num?)
              ?.toInt() ??
          0,
    );
  }
}