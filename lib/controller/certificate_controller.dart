// controllers/certificate_controller.dart
import 'package:get/get.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

import '../const/app_color.dart';

class CertificateController extends GetxController {
  var isLoading = false.obs;
  var certificates = <CertificateModel>[].obs;
  var downloadProgress = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadCertificates();
    _initializeDownloader();
  }

  void _initializeDownloader() async {
    await FlutterDownloader.initialize();
    FlutterDownloader.registerCallback(downloadCallback);
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    // Handle download progress updates
    Get.find<CertificateController>().downloadProgress[id] = progress;
  }

  Future<void> loadCertificates() async {
    try {
      isLoading(true);

      // API call will go here
      await Future.delayed(Duration(seconds: 1)); // Mock delay

      certificates.value = [
        CertificateModel(
          id: '1',
          title: 'Mathematics Excellence Certificate',
          courseName: 'Advanced Mathematics',
          completionDate: '2024-09-15',
          grade: 'A+',
          percentage: '95%',
          downloadUrl: 'https://example.com/certificates/math_cert.pdf',
          isDownloaded: false,
          certificateType: 'Course Completion',
        ),
        CertificateModel(
          id: '2',
          title: 'Science Achievement Award',
          courseName: 'Physics & Chemistry',
          completionDate: '2024-08-20',
          grade: 'A',
          percentage: '88%',
          downloadUrl: 'https://example.com/certificates/science_cert.pdf',
          isDownloaded: true,
          certificateType: 'Achievement',
        ),
        CertificateModel(
          id: '3',
          title: 'English Proficiency Certificate',
          courseName: 'English Grammar & Literature',
          completionDate: '2024-07-10',
          grade: 'A+',
          percentage: '92%',
          downloadUrl: 'https://example.com/certificates/english_cert.pdf',
          isDownloaded: false,
          certificateType: 'Proficiency',
        ),
        CertificateModel(
          id: '4',
          title: 'Quiz Master Badge',
          courseName: 'General Knowledge Quiz',
          completionDate: '2024-10-05',
          grade: 'Gold',
          percentage: '100%',
          downloadUrl: 'https://example.com/certificates/quiz_badge.pdf',
          isDownloaded: false,
          certificateType: 'Badge',
        ),
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load certificates');
    } finally {
      isLoading(false);
    }
  }

  Future<void> downloadCertificate(CertificateModel certificate) async {
    try {
      // Request storage permission
      var status = await Permission.storage.request();
      if (!status.isGranted) {
        Get.snackbar('Permission Denied', 'Storage permission is required to download certificates');
        return;
      }

      // Get download directory
      Directory? downloadsDir = await getExternalStorageDirectory();
      String downloadsPath = '${downloadsDir!.path}/Certificates';

      // Create certificates folder if it doesn't exist
      Directory certificatesDir = Directory(downloadsPath);
      if (!await certificatesDir.exists()) {
        await certificatesDir.create(recursive: true);
      }

      String fileName = '${certificate.title.replaceAll(' ', '_')}.pdf';

      // Start download
      final taskId = await FlutterDownloader.enqueue(
        url: certificate.downloadUrl,
        savedDir: downloadsPath,
        fileName: fileName,
        showNotification: true,
        openFileFromNotification: true,
      );

      if (taskId != null) {
        // Update certificate status
        int index = certificates.indexWhere((cert) => cert.id == certificate.id);
        if (index != -1) {
          certificates[index] = certificate.copyWith(isDownloaded: true);
          certificates.refresh();
        }

        Get.snackbar(
          'Download Started',
          'Certificate download has started. Check notification for progress.',
          backgroundColor: AppColors.success,
          colorText: AppColors.textWhite,
        );
      }
    } catch (e) {
      Get.snackbar('Download Error', 'Failed to download certificate: ${e.toString()}');
    }
  }

  Future<void> viewCertificate(CertificateModel certificate) async {
    // Navigate to certificate viewer or open PDF
    Get.snackbar('Opening Certificate', 'Opening ${certificate.title}...');
    // You can implement PDF viewer here
  }

  Future<void> shareCertificate(CertificateModel certificate) async {
    Get.snackbar('Sharing', 'Sharing ${certificate.title}...');
    // Implement sharing functionality
  }

  Future<void> refreshCertificates() async {
    await loadCertificates();
  }
}

class CertificateModel {
  final String id;
  final String title;
  final String courseName;
  final String completionDate;
  final String grade;
  final String percentage;
  final String downloadUrl;
  final bool isDownloaded;
  final String certificateType;

  CertificateModel({
    required this.id,
    required this.title,
    required this.courseName,
    required this.completionDate,
    required this.grade,
    required this.percentage,
    required this.downloadUrl,
    required this.isDownloaded,
    required this.certificateType,
  });

  CertificateModel copyWith({
    String? id,
    String? title,
    String? courseName,
    String? completionDate,
    String? grade,
    String? percentage,
    String? downloadUrl,
    bool? isDownloaded,
    String? certificateType,
  }) {
    return CertificateModel(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      completionDate: completionDate ?? this.completionDate,
      grade: grade ?? this.grade,
      percentage: percentage ?? this.percentage,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      certificateType: certificateType ?? this.certificateType,
    );
  }

  factory CertificateModel.fromJson(Map<String, dynamic> json) {
    return CertificateModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      courseName: json['course_name'] ?? '',
      completionDate: json['completion_date'] ?? '',
      grade: json['grade'] ?? '',
      percentage: json['percentage'] ?? '',
      downloadUrl: json['download_url'] ?? '',
      isDownloaded: json['is_downloaded'] ?? false,
      certificateType: json['certificate_type'] ?? '',
    );
  }
}
