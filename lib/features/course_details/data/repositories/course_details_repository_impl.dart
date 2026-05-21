import 'package:academy/features/course_details/data/models/section_model.dart';

import '../../domain/repositories/course_details_repository.dart';

import '../datasources/course_details_remote_data_source.dart';

import '../../../home/data/models/home_course_model.dart';

class CourseDetailsRepositoryImpl
    implements CourseDetailsRepository {

  CourseDetailsRepositoryImpl(
      this._remoteDataSource,
      );

  final CourseDetailsRemoteDataSource
  _remoteDataSource;

  @override
  Future<HomeCourseModel>
  getCourseDetails(
      String courseId,
      ) {
    return _remoteDataSource
        .getCourseDetails(
      courseId,
    );
  }

  @override
  Future<List<SectionModel>>
  getCourseContent(
      String courseId,
      ) {
    return _remoteDataSource
        .getCourseContent(
      courseId,
    );
  }
}