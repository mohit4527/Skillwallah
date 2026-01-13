// model/liveclass_model.dart
import 'package:flutter/material.dart';

class LiveClass {
  final String id;
  final String title;
  final String instructor;
  final String time;
  final String startTime;
  final String endTime;
  final Color color;
  final bool isLive;
  final String subject;
  final String classLevel; // e.g., "12 - English"
  final int joinedCount;
  final int totalSeats;
  final String thumbnailUrl;
  final String description;

  LiveClass({
    required this.id,
    required this.title,
    required this.instructor,
    required this.time,
    required this.startTime,
    required this.endTime,
    required this.color,
    required this.isLive,
    this.subject = 'All Students',
    this.classLevel = '12 - English',
    this.joinedCount = 0,
    this.totalSeats = 30,
    this.thumbnailUrl = '',
    this.description = '',
  });

  // From API JSON
  factory LiveClass.fromJson(Map<String, dynamic> json) {
    return LiveClass(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      instructor: json['instructor'] ?? '',
      time: json['time'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      color: _parseColor(json['color']),
      isLive: json['is_live'] ?? false,
      subject: json['subject'] ?? 'All Students',
      classLevel: json['class_level'] ?? '12 - English',
      joinedCount: json['joined_count'] ?? 0,
      totalSeats: json['total_seats'] ?? 30,
      thumbnailUrl: json['thumbnail_url'] ?? '',
      description: json['description'] ?? '',
    );
  }

  // To API JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'instructor': instructor,
      'time': time,
      'start_time': startTime,
      'end_time': endTime,
      'is_live': isLive,
      'subject': subject,
      'class_level': classLevel,
      'joined_count': joinedCount,
      'total_seats': totalSeats,
      'thumbnail_url': thumbnailUrl,
      'description': description,
    };
  }

  // Parse color from API
  static Color _parseColor(dynamic colorValue) {
    if (colorValue == null) return Colors.blue;
    if (colorValue is String) {
      return Color(int.parse(colorValue.replaceFirst('#', '0xFF')));
    }
    return Colors.blue;
  }
}
