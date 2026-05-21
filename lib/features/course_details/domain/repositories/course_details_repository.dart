import 'package:academy/features/course_details/data/models/section_model.dart';

import '../../../home/data/models/home_course_model.dart';


abstract class CourseDetailsRepository {

  Future<HomeCourseModel>
  getCourseDetails(
      String courseId,
      );

  Future<List<SectionModel>>
  getCourseContent(
      String courseId,
      );
}