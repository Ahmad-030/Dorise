import 'package:hive/hive.dart';

part 'AchievementModel.g.dart';

@HiveType(typeId: 3)
class AchievementModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String icon;

  @HiveField(4)
  bool isUnlocked;

  @HiveField(5)
  DateTime? unlockedAt;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  // Add this static method
  static List<AchievementModel> getDefaultAchievements() {
    return [
      AchievementModel(
        id: 'first_task',
        title: 'First Steps',
        description: 'Complete your first task',
        icon: '🎯',
      ),
      AchievementModel(
        id: 'daily_goal',
        title: 'Daily Champion',
        description: 'Complete 5 tasks in a single day',
        icon: '⭐',
      ),
      AchievementModel(
        id: 'week_streak',
        title: 'Week Warrior',
        description: 'Maintain a 7-day streak',
        icon: '🔥',
      ),
      AchievementModel(
        id: 'month_consistency',
        title: 'Monthly Master',
        description: 'Maintain a 30-day streak',
        icon: '💎',
      ),
      AchievementModel(
        id: 'hundred_tasks',
        title: 'Century Club',
        description: 'Complete 100 tasks',
        icon: '💯',
      ),
    ];
  }
}