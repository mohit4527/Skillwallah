// ========== COURSES API MODELS ==========

class CoursesResponse {
  final bool success;
  final List<CourseItem> courses;
  final int total;
  final BranchInfo branchInfo;

  CoursesResponse({
    required this.success,
    required this.courses,
    required this.total,
    required this.branchInfo,
  });

  factory CoursesResponse.fromJson(Map<String, dynamic> json) {
    return CoursesResponse(
      success: json['success'] ?? false,
      courses:
          (json['courses'] as List<dynamic>?)
              ?.map((item) => CourseItem.fromJson(item))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      branchInfo: BranchInfo.fromJson(json['branch_info'] ?? {}),
    );
  }
}

class CourseItem {
  final String id;
  final String courseName;
  final String courseCode;
  final String description;
  final String? instructor;
  final int duration;
  final String status;

  CourseItem({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.description,
    this.instructor,
    required this.duration,
    required this.status,
  });

  factory CourseItem.fromJson(Map<String, dynamic> json) {
    return CourseItem(
      id: json['id'] ?? '',
      courseName: json['course_name'] ?? '',
      courseCode: json['course_code'] ?? '',
      description: json['description'] ?? '',
      instructor: json['instructor'],
      duration: json['duration'] ?? 0,
      status: json['status'] ?? '',
    );
  }
}

class BranchInfo {
  final String branchCode;
  final String franchiseCode;

  BranchInfo({required this.branchCode, required this.franchiseCode});

  factory BranchInfo.fromJson(Map<String, dynamic> json) {
    return BranchInfo(
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
    );
  }
}
