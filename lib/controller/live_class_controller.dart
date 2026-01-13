// controller/live_class_controller.dart
import 'package:get/get.dart';
import '../const/app_color.dart';
import '../model/liveclass_model.dart';

class LiveClassController extends GetxController {
  // Observable list for live classes
  var liveClasses = <LiveClass>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLiveClasses(); // Load on init
  }

  // ✅ Fetch Live Classes from API
  Future<void> fetchLiveClasses() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // TODO: Replace with actual API call
      // final response = await http.get(Uri.parse('YOUR_API_URL/live-classes'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> jsonData = json.decode(response.body);
      //   liveClasses.value = jsonData.map((json) => LiveClass.fromJson(json)).toList();
      // }

      // Temporary mock data (Remove when API is ready)
      await Future.delayed(Duration(seconds: 1)); // Simulate network delay

      liveClasses.value = [
        LiveClass(
          id: '1',
          title: 'Machine Learning Basics',
          instructor: 'Kitani Minare',
          time: 'Today, 5:00 PM',
          startTime: '17:00',
          endTime: '18:00',
          color: AppColors.categoryTech,
          isLive: true,
          subject: 'All Students',
          classLevel: '12 - English',
          joinedCount: 9,
          totalSeats: 23,
        ),
        LiveClass(
          id: '2',
          title: 'Website Design Fundamentals',
          instructor: 'Kitani Minare',
          time: 'Tomorrow, 3:00 PM',
          startTime: '15:00',
          endTime: '16:00',
          color: AppColors.primaryOrange,
          isLive: false,
          subject: 'All Students',
          classLevel: '10 - English',
          joinedCount: 5,
          totalSeats: 30,
        ),
        LiveClass(
          id: '3',
          title: 'Math Advanced Concepts',
          instructor: 'John Doe',
          time: 'Today, 10:30 AM',
          startTime: '10:30',
          endTime: '11:30',
          color: AppColors.categoryTech,
          isLive: true,
          subject: 'Mathematics',
          classLevel: '12 - English',
          joinedCount: 15,
          totalSeats: 25,
        ),
        LiveClass(
          id: '4',
          title: 'English Grammar Mastery',
          instructor: 'Sarah Smith',
          time: 'Today, 11:30 AM',
          startTime: '11:30',
          endTime: '12:30',
          color: AppColors.primaryBlue,
          isLive: true,
          subject: 'English',
          classLevel: '11 - English',
          joinedCount: 12,
          totalSeats: 20,
        ),
        LiveClass(
          id: '5',
          title: 'Biology Cell Structure',
          instructor: 'Mike Ross',
          time: 'Tomorrow, 4:00 PM',
          startTime: '16:00',
          endTime: '17:00',
          color: AppColors.success,
          isLive: false,
          subject: 'Biology',
          classLevel: '10 - Hindi',
          joinedCount: 8,
          totalSeats: 30,
        ),
      ];

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to load live classes: $e';
      Get.snackbar(
        'Error',
        'Could not load live classes',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // ✅ Refresh live classes
  Future<void> refreshLiveClasses() async {
    await fetchLiveClasses();
  }

  // ✅ Join live class
  Future<void> joinLiveClass(LiveClass liveClass) async {
    try {
      // TODO: API call to join class
      // final response = await http.post(
      //   Uri.parse('YOUR_API_URL/join-class'),
      //   body: {'class_id': liveClass.id},
      // );

      Get.snackbar(
        'Joining Live Class',
        'Connecting to ${liveClass.title}...',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
      );

      // Navigate to live class screen
      // Get.to(() => LiveClassRoomScreen(liveClass: liveClass));

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to join class',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // ✅ Set reminder for upcoming class
  Future<void> setReminder(LiveClass liveClass) async {
    try {
      // TODO: API call to set reminder
      // final response = await http.post(
      //   Uri.parse('YOUR_API_URL/set-reminder'),
      //   body: {'class_id': liveClass.id},
      // );

      Get.snackbar(
        'Reminder Set',
        'You will be notified before ${liveClass.title}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primaryBlue,
        colorText: AppColors.textWhite,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to set reminder',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.textWhite,
      );
    }
  }

  // ✅ Get only live classes (currently happening)
  List<LiveClass> get currentLiveClasses {
    return liveClasses.where((c) => c.isLive).toList();
  }

  // ✅ Get upcoming classes (scheduled)
  List<LiveClass> get upcomingClasses {
    return liveClasses.where((c) => !c.isLive).toList();
  }

  // ✅ Get limited classes for home screen (first 2)
  List<LiveClass> get limitedClasses {
    return liveClasses.take(2).toList();
  }
}
