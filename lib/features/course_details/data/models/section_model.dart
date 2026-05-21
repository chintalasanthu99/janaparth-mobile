import 'topic_model.dart';

class SectionModel {

  const SectionModel({
    required this.sectionId,
    required this.sectionTitle,
    required this.orderIndex,
    required this.topics,
  });

  final String sectionId;

  final String sectionTitle;

  final int orderIndex;

  final List<TopicModel>
      topics;

  factory SectionModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return SectionModel(
      sectionId:
          json['sectionId'] ?? '',

      sectionTitle:
          json['sectionTitle'] ?? '',

      orderIndex:
          json['orderIndex'] ?? 0,

      topics:
          (json['topics']
                      as List<dynamic>? ??
                  [])
              .map(
                (e) =>
                    TopicModel
                        .fromJson(e),
              )
              .toList(),
    );
  }
}