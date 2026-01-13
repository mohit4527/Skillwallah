// screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skillwallah/screens/home/widget/ask_doubt.dart';
import 'package:skillwallah/screens/home/widget/course_card.dart';
import 'package:skillwallah/screens/drawer/custom_drawer.dart';
import 'package:skillwallah/screens/home/widget/hero_slider.dart';
import 'package:skillwallah/screens/home/widget/live_class.dart';
import 'package:skillwallah/screens/home/widget/notification_screen.dart';
import 'package:skillwallah/screens/home/widget/quic_action.dart';
import 'package:skillwallah/screens/home/widget/section_header.dart';
import 'package:skillwallah/screens/home/widget/todaystatuscard.dart';
import 'package:skillwallah/screens/home/widget/course_screen.dart' show CoursesScreen;
import 'package:skillwallah/screens/drawer/video_classes_screen.dart';
import '../../const/app_color.dart';
import '../../controller/home_controller.dart';
import '../../controller/live_class_controller.dart';
import '../../controller/dashboard_controller.dart';
import '../../controller/course_controller.dart';
import '../../controller/video_class_controller.dart';
import '../../model/dashboard_model.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.find();
  final LiveClassController liveClassController = Get.put(
    LiveClassController(),
  );
  final DashboardController dashboardController = Get.put(
    DashboardController(),
  );
  final CourseController courseController = Get.put(CourseController());
  final VideoClassController videoClassController = Get.put(VideoClassController());
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      drawer: CustomDrawer(),
      body: Obx(() {
        if (dashboardController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
            ),
          );
        }

        final dashboard = dashboardController.dashboardData.value;

        return RefreshIndicator(
          onRefresh: dashboardController.refreshDashboard,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Student Header Card
                if (dashboard != null) _buildStudentHeader(dashboard),
                SizedBox(height: 20),

                // Statistics Cards
                if (dashboard != null) _buildStatisticsSection(dashboard),
                SizedBox(height: 20),

                // Course Info Card
                if (dashboard != null) _buildCourseInfoCard(dashboard),
                SizedBox(height: 20),

                HeroSlider(),
                SizedBox(height: 20),

                // Courses Section
                SectionHeader(
                  title: 'explore_courses'.tr,
                  subtitle: 'free_premium_courses'.tr,
                  onSeeAll: () => Get.to(() => CoursesScreen()),
                ),
                SizedBox(height: 12),
                _buildCoursesSection(),
                SizedBox(height: 24),

                // Video Classes Section
                SectionHeader(
                  title: 'All Video Classes',
                  subtitle: 'Watch recorded video classes',
                  onSeeAll: () => Get.to(() => AllVideoClassesScreen()),
                ),
                SizedBox(height: 12),
                _buildVideoClassesSection(),

                SizedBox(height: 24),
                AskDoubtButton(),
                SizedBox(height: 24),
                QuickAccessSection(),
                SizedBox(height: 30),
                TodayStatsCard(),
                SizedBox(height: 24),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStudentHeader(DashboardResponse dashboard) {
    final student = dashboard.student;
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(student.photo),
            backgroundColor: Colors.white,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '${student.course} • ${student.batch}',
                  style: TextStyle(
                    color: AppColors.textWhite.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    student.status,
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection(DashboardResponse dashboard) {
    final stats = dashboard.statistics;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Progress',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Tests',
                  '${stats.completedTests}/${stats.totalTests}',
                  Icons.assignment_turned_in,
                  AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Progress',
                  '${stats.progressPercentage}%',
                  Icons.trending_up,
                  AppColors.success,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Paid',
                  '₹${stats.paidAmount.toStringAsFixed(0)}',
                  Icons.payment,
                  AppColors.success,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Due',
                  '₹${stats.dueAmount.toStringAsFixed(0)}',
                  Icons.account_balance_wallet,
                  AppColors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseInfoCard(DashboardResponse dashboard) {
    final course = dashboard.courseInfo;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.school, color: AppColors.primaryOrange, size: 28),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.courseName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      course.courseCode,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${course.duration} Year',
                  style: TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          if (course.description.isNotEmpty) ...[
            SizedBox(height: 12),
            Text(
              course.description,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
          SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.currency_rupee, size: 16, color: AppColors.success),
              Text(
                '${course.fee.toStringAsFixed(0)} Course Fee',
                style: TextStyle(
                  color: AppColors.success,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildCoursesSection() {
    return Obx(() {
      if (courseController.isLoading.value) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ),
        );
      }

      final courses = courseController.courses;

      if (courses.isEmpty) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Text(
              'No courses available',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        );
      }

      return SizedBox(
        height: 230,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: courses.length > 5 ? 5 : courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            return Container(
              width: 300,
              margin: EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    child: Center(
                      child: Icon(Icons.school, size: 50, color: Colors.white),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.courseName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          course.courseCode,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                            SizedBox(width: 4),
                            Text(
                              '${course.duration} hours',
                              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildVideoClassesSection() {
    return Obx(() {
      if (videoClassController.isLoading.value) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ),
        );
      }

      final videos = videoClassController.studyMaterials;

      if (videos.isEmpty) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Text(
              'No videos available',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        );
      }

      return SizedBox(
        height: 180,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: videos.length > 5 ? 5 : videos.length,
          itemBuilder: (context, index) {
            final video = videos[index];
            return Container(
              width: 280,
              margin: EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.grey200),
              ),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: AppColors.orangeGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.play_circle_filled, size: 35, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            video.title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text(
                            video.materialType.toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.primaryOrange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.cardBackground,
      elevation: 0,
      leading: Builder(
        builder:
            (context) => IconButton(
              icon: Icon(
                Icons.menu_rounded,
                color: AppColors.textPrimary,
                size: 28,
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${'welcome_back'.tr}, Alex 👋',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'nice_experience'.tr,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: Icon(
                Icons.notifications_outlined,
                color: AppColors.textPrimary,
                size: 30,
              ),
              onPressed: () {
                Get.to(() => NotificationScreen());
              },
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: Text(
                    '1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(right: 12, left: 8),
          child: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
          ),
        ),
      ],
    );
  }
}

class AllCoursesGrid extends StatelessWidget {
  final HomeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: 230,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.allCourses.length,
          itemBuilder: (context, index) {
            return CourseCard(course: controller.allCourses[index]);
          },
        ),
      ),
    );
  }
}
