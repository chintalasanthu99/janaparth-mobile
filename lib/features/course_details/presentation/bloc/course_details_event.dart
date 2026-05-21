abstract class CourseDetailsEvent {
  const CourseDetailsEvent();
}

class LoadCourseDetailsEvent
    extends CourseDetailsEvent {

  const LoadCourseDetailsEvent({
    required this.courseId,
  });

  final String courseId;
}