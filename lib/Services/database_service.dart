import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../Models/AchievementModel.dart';
import '../Models/UserStatsModel.dart';
import '../Models/task_model.dart';

class DatabaseService extends GetxService {
  late Box<TaskModel> taskBox;
  late Box<AchievementModel> achievementBox;
  late Box<UserStatsModel> statsBox;

  Future<DatabaseService> init() async {
    taskBox = await Hive.openBox<TaskModel>('tasks');
    achievementBox = await Hive.openBox<AchievementModel>('achievements');
    statsBox = await Hive.openBox<UserStatsModel>('stats');

    if (achievementBox.isEmpty) {
      final achievements = AchievementModel.getDefaultAchievements();
      for (var achievement in achievements) {
        await achievementBox.put(achievement.id, achievement);
      }
    }

    if (statsBox.isEmpty) {
      await statsBox.put('userStats', UserStatsModel());
    }

    return this;
  }

  Future<void> addTask(TaskModel task) async {
    await taskBox.put(task.id, task);
  }

  Future<void> updateTask(TaskModel task) async {
    await taskBox.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await taskBox.delete(id);
  }

  List<TaskModel> getAllTasks() {
    return taskBox.values.toList();
  }

  List<TaskModel> getActiveTasks() {
    return taskBox.values.where((task) => !task.isCompleted).toList();
  }

  Future<void> updateStats(UserStatsModel stats) async {
    await statsBox.put('userStats', stats);
  }

  UserStatsModel getStats() {
    return statsBox.get('userStats') ?? UserStatsModel();
  }

  Future<void> updateAchievement(AchievementModel achievement) async {
    await achievementBox.put(achievement.id, achievement);
  }

  List<AchievementModel> getAllAchievements() {
    return achievementBox.values.toList();
  }

  Future<void> resetAllData() async {
    await taskBox.clear();
    await statsBox.clear();
    await achievementBox.clear();

    final achievements = AchievementModel.getDefaultAchievements();
    for (var achievement in achievements) {
      await achievementBox.put(achievement.id, achievement);
    }
    await statsBox.put('userStats', UserStatsModel());
  }
}