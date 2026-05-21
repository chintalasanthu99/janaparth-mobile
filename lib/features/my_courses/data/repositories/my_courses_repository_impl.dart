  import '../../domain/repositories/my_courses_repository.dart';

import '../datasources/my_courses_remote_data_source.dart';
import '../models/my_course_model.dart';

class MyCoursesRepositoryImpl
    implements MyCoursesRepository {

  MyCoursesRepositoryImpl(
    this._remoteDataSource,
  );

  final MyCoursesRemoteDataSource
      _remoteDataSource;

  @override
  Future<List<MyCourseModel>>
  getMyCourses() {

    return _remoteDataSource
        .getMyCourses();
  }
}