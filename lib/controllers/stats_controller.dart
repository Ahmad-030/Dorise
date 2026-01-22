import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../Models/AchievementModel.dart';
import '../Models/UserStatsModel.dart';
import '../Services/database_service.dart';


class StatsController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();

  final stats = UserStatsModel().obs;
  final achievements = <AchievementModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadStats();
    loadAchievements();
  }

  void loadStats() {
    stats.value = _db.getStats();
  }

  void loadAchievements() {
    achievements.value = _db.getAllAchievements();
  }

  Future<void> onTaskCompleted() async {
    final currentStats = stats.value;

    currentStats.totalXP += 10;
    currentStats.totalTasksCompleted += 1;

    _updateStreak(currentStats);
    _updateDailyCompletions(currentStats);

    await _db.updateStats(currentStats);
    stats.value = currentStats;
    stats.refresh();

    await _checkAchievements();
  }

  void _updateStreak(UserStatsModel currentStats) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (currentStats.lastTaskCompletedDate == null) {
      currentStats.currentStreak = 1;
    } else {
      final lastDate = DateTime(
        currentStats.lastTaskCompletedDate!.year,
        currentStats.lastTaskCompletedDate!.month,
        currentStats.lastTaskCompletedDate!.day,
      );

      final difference = today.difference(lastDate).inDays;

      if (difference == 0) {
        // Same day
      } else if (difference == 1) {
        currentStats.currentStreak += 1;
      } else {
        currentStats.currentStreak = 1;
      }
    }

    currentStats.lastTaskCompletedDate = now;

    if (currentStats.currentStreak > currentStats.longestStreak) {
      currentStats.longestStreak = currentStats.currentStreak;
    }
  }

  void _updateDailyCompletions(UserStatsModel currentStats) {
    final dateKey = DateFormat('yyyy-MM-dd').format(DateTime.now());
    currentStats.dailyCompletions[dateKey] =
        (currentStats.dailyCompletions[dateKey] ?? 0) + 1;
  }

  Future<void> _checkAchievements() async {
    for (var achievement in achievements) {
      if (achievement.isUnlocked) continue;

      bool shouldUnlock = false;

      switch (achievement.id) {
        case 'first_task':
          shouldUnlock = stats.value.totalTasksCompleted >= 1;
          break;
        case 'daily_goal':
          final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
          shouldUnlock = (stats.value.dailyCompletions[today] ?? 0) >= 5;
          break;
        case 'week_streak':
          shouldUnlock = stats.value.currentStreak >= 7;
          break;
        case 'month_consistency':
          shouldUnlock = stats.value.currentStreak >= 30;
          break;
        case 'hundred_tasks':
          shouldUnlock = stats.value.totalTasksCompleted >= 100;
          break;
      }

      if (shouldUnlock) {
        achievement.isUnlocked = true;
        achievement.unlockedAt = DateTime.now();
        await _db.updateAchievement(achievement);

        // Show in-app snackbar instead of notification (NO PERMISSIONS)
        Get.snackbar(
          '🎉 Achievement Unlocked!',
          '${achievement.title} - ${achievement.description}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
          icon: Text(
            achievement.icon,
            style: const TextStyle(fontSize: 32),
          ),
        );
      }
    }

    loadAchievements();
  }

  int get todayCompletions {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return stats.value.dailyCompletions[today] ?? 0;
  }

  Map<String, int> get weeklyCompletions {
    final Map<String, int> weekly = {};
    final now = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      final dayKey = DateFormat('EEE').format(date);
      weekly[dayKey] = stats.value.dailyCompletions[dateKey] ?? 0;
    }

    return weekly;
  }

  Future<void> resetStats() async {
    await _db.resetAllData();
    loadStats();
    loadAchievements();
  }
}