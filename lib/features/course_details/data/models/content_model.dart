class ContentModel {

  const ContentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.fileKey,
    required this.streamUrl,
    required this.thumbnailUrl,
    required this.durationInMinutes,
    required this.isDemo,
    required this.isLocked,
    required this.isDownloadable,
    required this.isNotesAvailable,
    required this.orderIndex,
  });

  final String id;

  final String title;

  final String description;

  final String type;

  final String? fileKey;

  final String? streamUrl;

  final String? thumbnailUrl;

  final int? durationInMinutes;

  final bool isDemo;

  final bool isLocked;

  final bool isDownloadable;

  final bool isNotesAvailable;

  final int orderIndex;

  factory ContentModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return ContentModel(
      id:
          json['id']
              ?.toString() ??
          '',

      title:
          json['title']
              ?.toString() ??
          '',

      description:
          json['description']
              ?.toString() ??
          '',

      type:
          json['type']
              ?.toString() ??
          '',

      fileKey:
          json['fileKey']
              ?.toString(),

      streamUrl:
          json['streamUrl']
              ?.toString(),

      thumbnailUrl:
          json['thumbnailUrl']
              ?.toString(),

      durationInMinutes:
          (json[
                  'durationInMinutes']
              as num?)
              ?.toInt(),

      isDemo:
          json['isDemo']
              as bool? ??
          false,

      isLocked:
          json['isLocked']
              as bool? ??
          false,

      isDownloadable:
          json['isDownloadable']
              as bool? ??
          false,

      isNotesAvailable:
          json['isNotesAvailable']
              as bool? ??
          false,

      orderIndex:
          (json['orderIndex']
                  as num?)
              ?.toInt() ??
          0,
    );
  }
}