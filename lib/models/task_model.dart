import 'package:hive/hive.dart';

part 'task_model.g.dart';  // Add this line

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  DateTime dueDate;

  @HiveField(4)
  Priority priority;

  @HiveField(5)
  Recurrence? recurrence;

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  bool isCompleted;

  @HiveField(8)
  DateTime? completedAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.recurrence,
    required this.createdAt,
    this.isCompleted = false,
    this.completedAt,
  });
}

@HiveType(typeId: 1)
enum Priority {
  @HiveField(0)
  low,

  @HiveField(1)
  medium,

  @HiveField(2)
  high, value,
}

@HiveType(typeId: 2)
enum Recurrence {
  @HiveField(0)
  none,

  @HiveField(1)
  daily,

  @HiveField(2)
  weekly,

  @HiveField(3)
  monthly,
}