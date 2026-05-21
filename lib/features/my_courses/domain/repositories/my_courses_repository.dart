import '../../data/models/my_course_model.dart';

abstract class MyCoursesRepository {

  Future<List<MyCourseModel>>
  getMyCourses();
}