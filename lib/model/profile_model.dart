// ========== PROFILE MODEL ==========

class ProfileResponse {
  final bool success;
  final ProfileData data;
  final String message;

  ProfileResponse({
    required this.success,
    required this.data,
    required this.message,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      success: json['success'] ?? false,
      data: ProfileData.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
    );
  }
}

class ProfileData {
  final String id;
  final String name;
  final String email;
  final String status;
  final String admissionStatus;
  final String registrationNo;
  final String studentId;
  final String branch;
  final String branchCode;
  final String franchiseCode;
  final String mobile;
  final String phone;
  final String? doj;
  final String course;
  final String courseName;
  final String batch;
  final String batchName;
  final String father;
  final String fatherName;
  final String fatherPhone;
  final String motherName;
  final String? dob;
  final String? dateOfBirth;
  final String? gender;
  final String address;
  final String category;
  final String? joiningDate;
  final String admissionYear;
  final double totalFee;
  final double paidAmount;
  final double dueAmount;
  final int enrolledCourses;
  final String? lastLogin;
  final String? createdAt;
  final String? updatedAt;
  final String? updatedBy;
  final StudentInfo studentInfo;

  ProfileData({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
    required this.admissionStatus,
    required this.registrationNo,
    required this.studentId,
    required this.branch,
    required this.branchCode,
    required this.franchiseCode,
    required this.mobile,
    required this.phone,
    this.doj,
    required this.course,
    required this.courseName,
    required this.batch,
    required this.batchName,
    required this.father,
    required this.fatherName,
    required this.fatherPhone,
    required this.motherName,
    this.dob,
    this.dateOfBirth,
    this.gender,
    required this.address,
    required this.category,
    this.joiningDate,
    required this.admissionYear,
    required this.totalFee,
    required this.paidAmount,
    required this.dueAmount,
    required this.enrolledCourses,
    this.lastLogin,
    this.createdAt,
    this.updatedAt,
    this.updatedBy,
    required this.studentInfo,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      status: json['status'] ?? '',
      admissionStatus: json['admission_status'] ?? '',
      registrationNo: json['registrationNo'] ?? '',
      studentId: json['student_id'] ?? '',
      branch: json['branch'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
      mobile: json['mobile'] ?? '',
      phone: json['phone'] ?? '',
      doj: json['doj'],
      course: json['course'] ?? '',
      courseName: json['courseName'] ?? '',
      batch: json['batch'] ?? '',
      batchName: json['batchName'] ?? '',
      father: json['father'] ?? '',
      fatherName: json['fatherName'] ?? '',
      fatherPhone: json['fatherPhone'] ?? '',
      motherName: json['motherName'] ?? '',
      dob: json['dob'],
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      address: json['address'] ?? '',
      category: json['category'] ?? '',
      joiningDate: json['joiningDate'],
      admissionYear: json['admission_year'] ?? '',
      totalFee: (json['totalFee'] ?? 0).toDouble(),
      paidAmount: (json['paidAmount'] ?? 0).toDouble(),
      dueAmount: (json['dueAmount'] ?? 0).toDouble(),
      enrolledCourses: json['enrolledCourses'] ?? 0,
      lastLogin: json['lastLogin'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      updatedBy: json['updatedBy'],
      studentInfo: StudentInfo.fromJson(json['student_info'] ?? {}),
    );
  }
}

class StudentInfo {
  final String studentId;
  final String studentName;
  final String registrationNumber;
  final String branchCode;
  final String franchiseCode;
  final bool isBranchStudent;

  StudentInfo({
    required this.studentId,
    required this.studentName,
    required this.registrationNumber,
    required this.branchCode,
    required this.franchiseCode,
    required this.isBranchStudent,
  });

  factory StudentInfo.fromJson(Map<String, dynamic> json) {
    return StudentInfo(
      studentId: json['student_id'] ?? '',
      studentName: json['student_name'] ?? '',
      registrationNumber: json['registration_number'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
      isBranchStudent: json['is_branch_student'] ?? false,
    );
  }
}
