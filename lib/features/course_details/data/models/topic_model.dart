import 'content_model.dart';

class TopicModel {

  const TopicModel({
    required this.topicId,
    required this.topicTitle,
    required this.orderIndex,
    required this.contents,
  });

  final String topicId;

  final String topicTitle;

  final int orderIndex;

  final List<ContentModel>
      contents;

  factory TopicModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return TopicModel(
      topicId:
          json['topicId'] ?? '',

      topicTitle:
          json['topicTitle'] ?? '',

      orderIndex:
          json['orderIndex'] ?? 0,

      contents:
          (json['contents']
                      as List<dynamic>? ??
                  [])
              .map(
                (e) =>
                    ContentModel
                        .fromJson(e),
              )
              .toList(),
    );
  }
}