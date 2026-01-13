// ============ TODAY'S STATS CARD ============
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../const/app_color.dart';

class TodayStatsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'todays_overview'.tr,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.insights, color: AppColors.textWhite.withOpacity(0.8)),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStat('3', 'classes_today'.tr, Icons.video_library_outlined),
              Container(width: 1, height: 50, color: Colors.white24),
              _buildStat('2', 'pending_tasks'.tr, Icons.assignment_outlined),
              Container(width: 1, height: 50, color: Colors.white24),
              _buildStat('85%', 'progress_rate'.tr, Icons.trending_up),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.textWhite, size: 28),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textWhite.withOpacity(0.8),
            fontSize: 11,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}