// model/assignment_model.dart
import 'package:flutter/material.dart';

class Assignment {
  final String id;
  final String title;
  final String subject;
  final String description;
  final String dueDate;
  final String assignedDate;
  final AssignmentStatus status;
  final int totalMarks;
  final int? obtainedMarks; // null if not submitted
  final String teacherName;
  final Color subjectColor;
  final List<String> attachments;

  Assignment({
    required this.id,
    required this.title,
    required this.subject,
    required this.description,
    required this.dueDate,
    required this.assignedDate,
    required this.status,
    required this.totalMarks,
    this.obtainedMarks,
    required this.teacherName,
    required this.subjectColor,
    this.attachments = const [],
  });

  // From API JSON
  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      subject: json['subject'] ?? '',
      description: json['description'] ?? '',
      dueDate: json['due_date'] ?? '',
      assignedDate: json['assigned_date'] ?? '',
      status: _parseStatus(json['status']),
      totalMarks: json['total_marks'] ?? 0,
      obtainedMarks: json['obtained_marks'],
      teacherName: json['teacher_name'] ?? '',
      subjectColor: _parseColor(json['subject_color']),
      attachments: (json['attachments'] as List?)?.cast<String>() ?? [],
    );
  }

  // To API JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'description': description,
      'due_date': dueDate,
      'assigned_date': assignedDate,
      'status': status.toString().split('.').last,
      'total_marks': totalMarks,
      'obtained_marks': obtainedMarks,
      'teacher_name': teacherName,
      'attachments': attachments,
    };
  }

  static AssignmentStatus _parseStatus(dynamic status) {
    if (status == null) return AssignmentStatus.pending;
    switch (status.toString().toLowerCase()) {
      case 'submitted':
        return AssignmentStatus.submitted;
      case 'graded':
        return AssignmentStatus.graded;
      case 'overdue':
        return AssignmentStatus.overdue;
      default:
        return AssignmentStatus.pending;
    }
  }

  static Color _parseColor(dynamic color) {
    if (color == null) return Colors.blue;
    if (color is String) {
      return Color(int.parse(color.replaceFirst('#', '0xFF')));
    }
    return Colors.blue;
  }

  bool get isOverdue => status == AssignmentStatus.overdue;
  bool get isSubmitted => status == AssignmentStatus.submitted || status == AssignmentStatus.graded;
}

enum AssignmentStatus {
  pending,
  submitted,
  graded,
  overdue,
}
