// controller/assignment_controller.dart
import 'package:get/get.dart';
import '../const/app_color.dart';
import '../model/assignment_model.dart';

class AssignmentController extends GetxController {
  var assignments = <Assignment>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAssignments();
  }

  // ✅ Fetch Assignments from API
  Future<void> fetchAssignments() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // TODO: Replace with actual API call
      // final response = await http.get(Uri.parse('YOUR_API_URL/assignments'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> jsonData = json.decode(response.body);
      //   assignments.value = jsonData.map((json) => Assignment.fromJson(json)).toList();
      // }

      // Temporary mock data
      await Future.delayed(Duration(seconds: 1));

      assignments.value = [
        Assignment(
          id: '1',
          title: 'Mathematics Assignment 1',
          subject: 'Mathematics',
          description: 'Complete exercises from Chapter 5: Quadratic Equations',
          dueDate: '2025-11-15',
          assignedDate: '2025-11-05',
          status: AssignmentStatus.pending,
          totalMarks: 50,
          teacherName: 'Mr. Sharma',
          subjectColor: AppColors.categoryTech,
          attachments: ['chapter5.pdf', 'worksheet.pdf'],
        ),
        Assignment(
          id: '2',
          title: 'English Essay Writing',
          subject: 'English',
          description: 'Write an essay on "Climate Change and Its Impact"',
          dueDate: '2025-11-12',
          assignedDate: '2025-11-03',
          status: AssignmentStatus.submitted,
          totalMarks: 30,
          teacherName: 'Ms. Verma',
          subjectColor: AppColors.categoryLanguage,
        ),
        Assignment(
          id: '3',
          title: 'Science Project',
          subject: 'Science',
          description: 'Create a model of Solar System with labels',
          dueDate: '2025-11-20',
          assignedDate: '2025-11-01',
          status: AssignmentStatus.pending,
          totalMarks: 40,
          teacherName: 'Dr. Patel',
          subjectColor: AppColors.success,
          attachments: ['project_guidelines.pdf'],
        ),
        Assignment(
          id: '4',
          title: 'History Assignment',
          subject: 'History',
          description: 'Answer questions from Chapter: Indian Independence Movement',
          dueDate: '2025-11-08',
          assignedDate: '2025-10-25',
          status: AssignmentStatus.overdue,
          totalMarks: 25,
          teacherName: 'Mr. Singh',
          subjectColor: AppColors.warning,
        ),
        Assignment(
          id: '5',
          title: 'Computer Programming Lab',
          subject: 'Computer Science',
          description: 'Write a program to implement Binary Search',
          dueDate: '2025-11-10',
          assignedDate: '2025-11-02',
          status: AssignmentStatus.graded,
          totalMarks: 20,
          obtainedMarks: 18,
          teacherName: 'Ms. Reddy',
          subjectColor: AppColors.primaryBlue,
        ),
      ];

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to load assignments: $e';
      Get.snackbar(
        'Error',
        'Could not load assignments',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // ✅ Refresh assignments
  Future<void> refreshAssignments() async {
    await fetchAssignments();
  }

  // ✅ Submit assignment
  Future<void> submitAssignment(Assignment assignment) async {
    try {
      // TODO: API call to submit
      Get.snackbar(
        'Success',
        'Assignment "${assignment.title}" submitted successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
      );

      // Update status locally
      final index = assignments.indexWhere((a) => a.id == assignment.id);
      if (index != -1) {
        assignments[index] = Assignment(
          id: assignment.id,
          title: assignment.title,
          subject: assignment.subject,
          description: assignment.description,
          dueDate: assignment.dueDate,
          assignedDate: assignment.assignedDate,
          status: AssignmentStatus.submitted,
          totalMarks: assignment.totalMarks,
          obtainedMarks: assignment.obtainedMarks,
          teacherName: assignment.teacherName,
          subjectColor: assignment.subjectColor,
          attachments: assignment.attachments,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to submit assignment',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // ✅ Filter assignments by status
  List<Assignment> get pendingAssignments {
    return assignments.where((a) => a.status == AssignmentStatus.pending).toList();
  }

  List<Assignment> get submittedAssignments {
    return assignments.where((a) => a.status == AssignmentStatus.submitted).toList();
  }

  List<Assignment> get gradedAssignments {
    return assignments.where((a) => a.status == AssignmentStatus.graded).toList();
  }

  List<Assignment> get overdueAssignments {
    return assignments.where((a) => a.status == AssignmentStatus.overdue).toList();
  }
}
