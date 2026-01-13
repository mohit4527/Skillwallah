// ========== SUBJECTS API MODEL ==========

class SubjectItem {
  final String id;
  final String subjectName;
  final String subjectCode;
  final String programId;
  final String? programName;
  final String courseId;
  final String? courseName;
  final int? semester;
  final int? credits;
  final String subjectType;
  final String description;
  final String syllabusTopics;
  final String referenceBooks;
  final int totalBatches;
  final int totalMaterials;
  final String status;
  final String branchCode;
  final String franchiseCode;
  final String createdAt;
  final String updatedAt;

  SubjectItem({
    required this.id,
    required this.subjectName,
    required this.subjectCode,
    required this.programId,
    this.programName,
    required this.courseId,
    this.courseName,
    this.semester,
    this.credits,
    required this.subjectType,
    required this.description,
    required this.syllabusTopics,
    required this.referenceBooks,
    required this.totalBatches,
    required this.totalMaterials,
    required this.status,
    required this.branchCode,
    required this.franchiseCode,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubjectItem.fromJson(Map<String, dynamic> json) {
    return SubjectItem(
      id: json['id'] ?? '',
      subjectName: json['subject_name'] ?? '',
      subjectCode: json['subject_code'] ?? '',
      programId: json['program_id'] ?? '',
      programName: json['program_name'],
      courseId: json['course_id'] ?? '',
      courseName: json['course_name'],
      semester: json['semester'],
      credits: json['credits'],
      subjectType: json['subject_type'] ?? 'theory',
      description: json['description'] ?? '',
      syllabusTopics: json['syllabus_topics'] ?? '',
      referenceBooks: json['reference_books'] ?? '',
      totalBatches: json['total_batches'] ?? 0,
      totalMaterials: json['total_materials'] ?? 0,
      status: json['status'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
