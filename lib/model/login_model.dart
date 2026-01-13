// ========== LOGIN RESPONSE MODEL ==========

class LoginResponse {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final UserData user;
  final String message;

  LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.user,
    required this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      tokenType: json['token_type'] ?? '',
      user: UserData.fromJson(json['user'] ?? {}),
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'token_type': tokenType,
      'user': user.toJson(),
      'message': message,
    };
  }
}

class UserData {
  final String id;
  final String name;
  final String email;
  final String role;
  final String branchCode;
  final String franchiseCode;
  final String registrationNumber;
  final String studentId;
  final String course;
  final String batch;
  final String contactNumber;
  final bool isBranchStudent;
  final String dashboardRoute;
  final List<String> permissions;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.branchCode,
    required this.franchiseCode,
    required this.registrationNumber,
    required this.studentId,
    required this.course,
    required this.batch,
    required this.contactNumber,
    required this.isBranchStudent,
    required this.dashboardRoute,
    required this.permissions,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
      registrationNumber: json['registration_number'] ?? '',
      studentId: json['student_id'] ?? '',
      course: json['course'] ?? '',
      batch: json['batch'] ?? '',
      contactNumber: json['contact_number'] ?? '',
      isBranchStudent: json['is_branch_student'] ?? false,
      dashboardRoute: json['dashboard_route'] ?? '',
      permissions: List<String>.from(json['permissions'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      '_id': id,
      'name': name,
      'email': email,
      'role': role,
      'branch_code': branchCode,
      'franchise_code': franchiseCode,
      'registration_number': registrationNumber,
      'student_id': studentId,
      'course': course,
      'batch': batch,
      'contact_number': contactNumber,
      'is_branch_student': isBranchStudent,
      'dashboard_route': dashboardRoute,
      'permissions': permissions,
    };
  }
}
