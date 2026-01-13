// ========== STUDY MATERIALS API MODEL ==========

class StudyMaterialsResponse {
  final bool success;
  final List<StudyMaterialItem> studyMaterials;
  final int total;
  final BranchInfoMaterial branchInfo;

  StudyMaterialsResponse({
    required this.success,
    required this.studyMaterials,
    required this.total,
    required this.branchInfo,
  });

  factory StudyMaterialsResponse.fromJson(Map<String, dynamic> json) {
    return StudyMaterialsResponse(
      success: json['success'] ?? false,
      studyMaterials:
          (json['study_materials'] as List<dynamic>?)
              ?.map((item) => StudyMaterialItem.fromJson(item))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      branchInfo: BranchInfoMaterial.fromJson(json['branch_info'] ?? {}),
    );
  }
}

class StudyMaterialItem {
  final String id;
  final String title;
  final String description;
  final String materialType;
  final String fileUrl;
  final String? thumbnailUrl;
  final String uploadedBy;
  final String status;
  final String createdAt;

  StudyMaterialItem({
    required this.id,
    required this.title,
    required this.description,
    required this.materialType,
    required this.fileUrl,
    this.thumbnailUrl,
    required this.uploadedBy,
    required this.status,
    required this.createdAt,
  });

  factory StudyMaterialItem.fromJson(Map<String, dynamic> json) {
    return StudyMaterialItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      materialType: json['material_type'] ?? '',
      fileUrl: json['file_url'] ?? '',
      thumbnailUrl: json['thumbnail_url'],
      uploadedBy: json['uploaded_by'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}

class BranchInfoMaterial {
  final String branchCode;
  final String franchiseCode;

  BranchInfoMaterial({required this.branchCode, required this.franchiseCode});

  factory BranchInfoMaterial.fromJson(Map<String, dynamic> json) {
    return BranchInfoMaterial(
      branchCode: json['branch_code'] ?? '',
      franchiseCode: json['franchise_code'] ?? '',
    );
  }
}
