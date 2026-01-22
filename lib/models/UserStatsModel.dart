import 'package:hive/hive.dart';

part 'UserStatsModel.g.dart';

@HiveType(typeId: 4)
class UserStatsModel extends HiveObject {
  @HiveField(0)
  int totalTasksCompleted;

  @HiveField(1)
  int currentStreak;

  @HiveField(2)
  int longestStreak;

  @HiveField(3)
  DateTime? lastTaskCompletedDate;

  @HiveField(4)
  int totalXP;

  @HiveField(5)
  Map<String, int> dailyCompletions;

  UserStatsModel({
    this.totalTasksCompleted = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastTaskCompletedDate,
    this.totalXP = 0,
    Map<String, int>? dailyCompletions,
  }) : dailyCompletions = dailyCompletions ?? {};

  // Computed properties for leveling system
  int get level => (totalXP / 100).floor() + 1;

  int get currentLevelXP => totalXP % 100;

  int get xpForNextLevel => 100;
}