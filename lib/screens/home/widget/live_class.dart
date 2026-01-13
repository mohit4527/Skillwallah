// screens/live_classes/all_live_classes_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../const/app_color.dart';
import '../../../controller/live_class_controller.dart';
import '../../../model/liveclass_model.dart';

class AllLiveClassesScreen extends StatelessWidget {
  const AllLiveClassesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LiveClassController controller = Get.find<LiveClassController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Online Live Classes',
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
          decoration: BoxDecoration(gradient: AppColors.orangeGradient),
        ),
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.liveClasses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.video_library_outlined,
                  size: 80,
                  color: AppColors.grey300,
                ),
                SizedBox(height: 16),
                Text(
                  'No live classes available',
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
          onRefresh: controller.refreshLiveClasses,
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: controller.liveClasses.length,
            itemBuilder: (context, index) {
              return LiveClassCard(liveClass: controller.liveClasses[index]);
            },
          ),
        );
      }),
    );
  }
}

// LiveClassFullCard widget (same as before with updated actions)
// LiveClassCard - Student Only (Compact Version)
class LiveClassCard extends StatelessWidget {
  final LiveClass liveClass;
  const LiveClassCard({required this.liveClass});

  @override
  Widget build(BuildContext context) {
    final LiveClassController controller = Get.find();

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.3), width: 1.5),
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
          // Badges
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (liveClass.isLive)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'LIVE',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: AppColors.success.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  liveClass.subject,
                  style: TextStyle(
                    color: AppColors.success,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          Text(
            liveClass.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 3),

          Text(
            liveClass.classLevel,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),

          SizedBox(height: 8),

          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 14,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: 4),
              Text(
                '${liveClass.startTime} - ${liveClass.endTime}',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),

          SizedBox(height: 6),

          Row(
            children: [
              Icon(
                Icons.people_outline_rounded,
                size: 14,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: 4),
              Text(
                '${liveClass.joinedCount} joined • ${liveClass.totalSeats} seats',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),

          SizedBox(height: 10),

          // ✅ STUDENT BUTTONS
          Row(
            children: [
              // Details Button
              Expanded(
                flex: 2,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.bottomSheet(
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              liveClass.title,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text('Instructor: ${liveClass.instructor}'),
                            Text('Time: ${liveClass.time}'),
                            Text('Subject: ${liveClass.subject}'),
                            Text('Class Level: ${liveClass.classLevel}'),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.info_outline_rounded, size: 16),
                  label: Text(
                    'Details',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: BorderSide(color: AppColors.grey300, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),

              SizedBox(width: 8),

              // ✅ JOIN LIVE / REMIND ME BUTTON (Student View)
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.error,
                        AppColors.error.withOpacity(0.85),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (liveClass.isLive) {
                        // ✅ LIVE class - Join karo
                        controller.joinLiveClass(liveClass);
                        Get.snackbar(
                          'Joining Live Class',
                          'Connecting to ${liveClass.title}...',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: AppColors.success,
                          colorText: AppColors.textWhite,
                        );
                      } else {
                        // ✅ Upcoming class - Reminder set karo
                        controller.setReminder(liveClass);
                      }
                    },
                    icon: Icon(
                      liveClass.isLive
                          ? Icons.play_arrow_rounded
                          : Icons.notifications_outlined,
                      size: 18,
                    ),
                    label: Text(
                      liveClass.isLive
                          ? 'Join Live'
                          : 'Remind Me', // ✅ Student version
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: AppColors.textWhite,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
