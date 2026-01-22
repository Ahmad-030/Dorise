import 'package:get/get.dart';

// NO PERMISSIONS VERSION - All notification functions are disabled
// This service exists for compatibility but does nothing
class NotificationService extends GetxService {
  Future<NotificationService> init() async {
    // No initialization needed - notifications disabled
    return this;
  }

  Future<void> scheduleTaskReminder(
      String id,
      String title,
      DateTime scheduledDate,
      ) async {
    // Notifications disabled - no permissions required
    // App works fully without notifications
  }

  Future<void> cancelNotification(String id) async {
    // No-op
  }

  Future<void> showAchievementNotification(String title, String description) async {
    // No-op - achievements shown in-app only
  }
}