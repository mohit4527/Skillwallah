// screens/assignments/assignments_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/app_color.dart';
import '../../controller/assignment_controller.dart';
import '../../model/assignment_model.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AssignmentController controller = Get.put(AssignmentController());

    return Scaffold(
      appBar: AppBar(
        title: Text(
            'my_assignments'.tr,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textWhite),
          onPressed: () => Get.back(),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: AppColors.orangeGradient,
          ),
        ),
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.assignments.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.assignment_outlined, size: 80, color: AppColors.grey300),
                SizedBox(height: 16),
                Text(
                  'no_assignments_available'.tr,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshAssignments,
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: controller.assignments.length,
            itemBuilder: (context, index) {
              return AssignmentCard(
                assignment: controller.assignments[index],
              );
            },
          ),
        );
      }),
    );
  }
}

// Assignment Card Widget
class AssignmentCard extends StatelessWidget {
  final Assignment assignment;
  const AssignmentCard({required this.assignment});

  @override
  Widget build(BuildContext context) {
    final AssignmentController controller = Get.find();

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getStatusColor(assignment.status).withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withOpacity(0.2),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Status Badge + Subject
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Status Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _getStatusColor(assignment.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _getStatusText(assignment.status),
                  style: TextStyle(
                    color: _getStatusColor(assignment.status),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Subject Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: assignment.subjectColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  assignment.subject,
                  style: TextStyle(
                    color: assignment.subjectColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12),

          // Title
          Text(
            assignment.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),

          SizedBox(height: 6),

          // Description
          Text(
            assignment.description,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 10),

          // Teacher & Dates Info
          Row(
            children: [
              Icon(Icons.person_outline, size: 14, color: AppColors.textSecondary),
              SizedBox(width: 4),
              Text(
                assignment.teacherName,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
              SizedBox(width: 12),
              Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.textSecondary),
              SizedBox(width: 4),
              Text(
                'Due: ${assignment.dueDate}',
                style: TextStyle(
                  color: assignment.isOverdue ? AppColors.error : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: assignment.isOverdue ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          // Marks (if graded)
          if (assignment.status == AssignmentStatus.graded)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.grade_outlined, size: 16, color: AppColors.success),
                  SizedBox(width: 6),
                  Text(
                    'Marks: ${assignment.obtainedMarks}/${assignment.totalMarks}',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          SizedBox(height: 12),

          // Action Buttons
          Row(
            children: [
              // View Details Button
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showAssignmentDetails(context, assignment);
                  },
                  icon: Icon(Icons.info_outline, size: 16),
                  label: Text('details'.tr, style: TextStyle(fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: BorderSide(color: AppColors.grey300, width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),

              SizedBox(width: 10),

              // Submit/View Button
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (assignment.status == AssignmentStatus.pending) {
                      controller.submitAssignment(assignment);
                    } else {
                      Get.snackbar(
                        'Info',
                        'Assignment already ${_getStatusText(assignment.status)}',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    }
                  },
                  icon: Icon(
                    assignment.status == AssignmentStatus.pending
                        ? Icons.upload_outlined
                        : Icons.check_circle_outline,
                    size: 16,
                  ),
                  label: Text(
                    assignment.status == AssignmentStatus.pending ? 'submit'.tr : 'submitted'.tr,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: assignment.status == AssignmentStatus.pending
                        ? AppColors.primaryBlue
                        : AppColors.success,
                    foregroundColor: AppColors.textWhite,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(AssignmentStatus status) {
    switch (status) {
      case AssignmentStatus.pending:
        return AppColors.warning;
      case AssignmentStatus.submitted:
        return AppColors.info;
      case AssignmentStatus.graded:
        return AppColors.success;
      case AssignmentStatus.overdue:
        return AppColors.error;
    }
  }

  String _getStatusText(AssignmentStatus status) {
    switch (status) {
      case AssignmentStatus.pending:
        return 'pending'.tr;
      case AssignmentStatus.submitted:
        return 'submitted'.tr;
      case AssignmentStatus.graded:
        return 'GRADED';
      case AssignmentStatus.overdue:
        return 'OVERDUE';
    }
  }

  void _showAssignmentDetails(BuildContext context, Assignment assignment) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assignment.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text('Subject: ${assignment.subject}'),
            Text('Teacher: ${assignment.teacherName}'),
            Text('Assigned: ${assignment.assignedDate}'),
            Text('Due: ${assignment.dueDate}'),
            Text('Total Marks: ${assignment.totalMarks}'),
            if (assignment.obtainedMarks != null)
              Text('Obtained Marks: ${assignment.obtainedMarks}'),
            SizedBox(height: 12),
            Text(
              'Description:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(assignment.description),
            if (assignment.attachments.isNotEmpty) ...[
              SizedBox(height: 12),
              Text(
                'Attachments:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ...assignment.attachments.map((file) => Text('• $file')),
            ],
          ],
        ),
      ),
    );
  }
}
