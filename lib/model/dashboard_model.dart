// ========== DASHBOARD API MODEL ==========

class DashboardResponse {
  final bool success;
  final StudentInfo student;
  final CourseInfo courseInfo;
  final Statistics statistics;
  final List<dynamic> tests;
  final List<dynamic> studyMaterials;
  final List<dynamic> recentActivities;

  DashboardResponse({
    required this.success,
    required this.student,
    required this.courseInfo,
    required this.statistics,
    required this.tests,
    required this.studyMaterials,
    required this.recentActivities,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      success: json['success'] ?? false,
      student: StudentInfo.fromJson(json['student'] ?? {}),
      courseInfo: CourseInfo.fromJson(json['course_info'] ?? {}),
      statistics: Statistics.fromJson(json['statistics'] ?? {}),
      tests: json['tests'] ?? [],
      studyMaterials: json['study_materials'] ?? [],
      recentActivities: json['recent_activities'] ?? [],
    );
  }
}

class StudentInfo {
  final String id;
  final String studentId;
  final String name;
  final String email;
  final String contact;
  final String course;
  final String batch;
  final String branch;
  final String registrationNumber;
  final String admissionDate;
  final String status;
  final String photo;
  final String branchCode;
  final String franchiseCode;

  StudentInfo({
    required this.id,
    required this.studentId,
    required this.name,
    required this.email,
    required this.contact,
    required this.course,
    required this.batch,
    required this.branch,
    required this.registrationNumber,
    required this.admissionDate,
    required this.status,
    required this.photo,
    required this.branchCode,
    required this.franchiseCode,
  });

  factory StudentInfo.fromJson(Map<String, dynamic> json) {
    return StudentInfo(
      id: json['id'] ?? '',
      studentId: json['student_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      contact: json['contact'] ?? '',
      course: json['course'] ?? '',
      batch: json['batch'] ?? '',
      branch: json['branch'] ?? '',
      registrationNumber: json['registration_number'] ?? '',
      admissionDate: json['admission_date'] ?? '',
      status: json['status'] ?? '',
      photo: json['photo'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
    );
  }
}

class CourseInfo {
  final String courseName;
  final String courseCode;
  final int duration;
  final double fee;
  final String description;

  CourseInfo({
    required this.courseName,
    required this.courseCode,
    required this.duration,
    required this.fee,
    required this.description,
  });

  factory CourseInfo.fromJson(Map<String, dynamic> json) {
    return CourseInfo(
      courseName: json['course_name'] ?? '',
      courseCode: json['course_code'] ?? '',
      duration: json['duration'] ?? 0,
      fee: (json['fee'] ?? 0).toDouble(),
      description: json['description'] ?? '',
    );
  }
}

class Statistics {
  final int totalTests;
  final int availableTests;
  final int completedTests;
  final int pendingTests;
  final double totalFee;
  final double netFee;
  final double paidAmount;
  final double dueAmount;
  final int progressPercentage;

  Statistics({
    required this.totalTests,
    required this.availableTests,
    required this.completedTests,
    required this.pendingTests,
    required this.totalFee,
    required this.netFee,
    required this.paidAmount,
    required this.dueAmount,
    required this.progressPercentage,
  });

  factory Statistics.fromJson(Map<String, dynamic> json) {
    return Statistics(
      totalTests: json['total_tests'] ?? 0,
      availableTests: json['available_tests'] ?? 0,
      completedTests: json['completed_tests'] ?? 0,
      pendingTests: json['pending_tests'] ?? 0,
      totalFee: (json['total_fee'] ?? 0).toDouble(),
      netFee: (json['net_fee'] ?? 0).toDouble(),
      paidAmount: (json['paid_amount'] ?? 0).toDouble(),
      dueAmount: (json['due_amount'] ?? 0).toDouble(),
      progressPercentage: json['progress_percentage'] ?? 0,
    );
  }
}
