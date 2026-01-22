import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../Models/task_model.dart';
import '../Services/database_service.dart';
import '../Services/StorageService.dart';
import 'stats_controller.dart';


class TaskController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();
  final StorageService _storage = Get.find<StorageService>();

  final tasks = <TaskModel>[].obs;
  final sortBy = 'dueDate'.obs;

  @override
  void onInit() {
    super.onInit();
    sortBy.value = _storage.sortBy;
    loadTasks();
  }

  void loadTasks() {
    tasks.value = _db.getAllTasks();
    _sortTasks();
  }

  Future<void> addTask(TaskModel task) async {
    await _db.addTask(task);
    // No notifications - app is permission-free
    loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    await _db.updateTask(task);
    loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await _db.deleteTask(id);
    loadTasks();
  }

  Future<void> toggleTaskComplete(TaskModel task) async {
    task.isCompleted = !task.isCompleted;
    task.completedAt = task.isCompleted ? DateTime.now() : null;

    await _db.updateTask(task);

    if (task.isCompleted) {
      final statsController = Get.find<StatsController>();
      await statsController.onTaskCompleted();

      if (task.recurrence != null && task.recurrence != Recurrence.none) {
        await _createRecurringTask(task);
      }
    }

    loadTasks();
  }

  Future<void> _createRecurringTask(TaskModel completedTask) async {
    DateTime newDueDate;

    switch (completedTask.recurrence) {
      case Recurrence.daily:
        newDueDate = completedTask.dueDate.add(const Duration(days: 1));
        break;
      case Recurrence.weekly:
        newDueDate = completedTask.dueDate.add(const Duration(days: 7));
        break;
      default:
        return;
    }

    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: completedTask.title,
      description: completedTask.description,
      dueDate: newDueDate,
      priority: completedTask.priority,
      recurrence: completedTask.recurrence,
      createdAt: DateTime.now(),
    );

    await addTask(newTask);
  }

  void setSortBy(String value) {
    sortBy.value = value;
    _storage.setSortBy(value);
    _sortTasks();
  }

  void _sortTasks() {
    if (sortBy.value == 'dueDate') {
      tasks.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    } else if (sortBy.value == 'priority') {
      tasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    }
    tasks.refresh();
  }

  List<TaskModel> get activeTasks =>
      tasks.where((task) => !task.isCompleted).toList();

  List<TaskModel> get completedTasks =>
      tasks.where((task) => task.isCompleted).toList();

  List<TaskModel> get todayTasks {
    final today = DateTime.now();
    return activeTasks.where((task) {
      return task.dueDate.year == today.year &&
          task.dueDate.month == today.month &&
          task.dueDate.day == today.day;
    }).toList();
  }
}