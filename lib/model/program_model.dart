// ========== PROGRAMS API MODEL ==========

class ProgramItem {
  final String id;
  final String programName;
  final String programCode;
  final String description;
  final String programType;
  final double durationYears;
  final int totalSemesters;
  final String eligibility;
  final double programFee;
  final int totalCourses;
  final int totalStudents;
  final String status;
  final String branchCode;
  final String franchiseCode;
  final String createdAt;
  final String updatedAt;

  ProgramItem({
    required this.id,
    required this.programName,
    required this.programCode,
    required this.description,
    required this.programType,
    required this.durationYears,
    required this.totalSemesters,
    required this.eligibility,
    required this.programFee,
    required this.totalCourses,
    required this.totalStudents,
    required this.status,
    required this.branchCode,
    required this.franchiseCode,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProgramItem.fromJson(Map<String, dynamic> json) {
    return ProgramItem(
      id: json['id'] ?? '',
      programName: json['program_name'] ?? '',
      programCode: json['program_code'] ?? '',
      description: json['description'] ?? '',
      programType: json['program_type'] ?? '',
      durationYears: (json['duration_years'] ?? 0).toDouble(),
      totalSemesters: json['total_semesters'] ?? 0,
      eligibility: json['eligibility'] ?? '',
      programFee: (json['program_fee'] ?? 0).toDouble(),
      totalCourses: json['total_courses'] ?? 0,
      totalStudents: json['total_students'] ?? 0,
      status: json['status'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
