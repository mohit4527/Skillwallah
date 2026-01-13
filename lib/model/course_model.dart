// model/course_model.dart
import 'package:flutter/material.dart';

class Course {
  final String id;
  final String title;
  final String instructor;
  final double rating;
  final String progress;
  final Color color;
  final bool isPaid;
  final int price;
  bool isEnrolled;

  Course(
      this.title,
      this.instructor,
      this.rating,
      this.progress,
      this.color, {
        this.isPaid = false,
        this.price = 0,
        this.isEnrolled = false,
      }) : id = DateTime.now().millisecondsSinceEpoch.toString() + title.hashCode.toString();

  // Helper method to enroll
  void enroll() {
    isEnrolled = true;
  }
}