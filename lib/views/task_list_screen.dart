
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/task_controller.dart';
import '../widgets/task_card.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<TaskController>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tasks'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'Active'),
              Tab(icon: Icon(Icons.check_circle), text: 'Completed'),
            ],
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.sort),
              onSelected: (value) => taskController.setSortBy(value),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'dueDate',
                  child: Text('Sort by Due Date'),
                ),
                const PopupMenuItem(
                  value: 'priority',
                  child: Text('Sort by Priority'),
                ),
              ],
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _buildTaskList(taskController, false),
            _buildTaskList(taskController, true),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskList(TaskController controller, bool showCompleted) {
    return Obx(() {
      final tasks = showCompleted
          ? controller.completedTasks
          : controller.activeTasks;

      if (tasks.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                showCompleted ? Icons.check_circle_outline : Icons.inbox,
                size: 80,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 16),
              Text(
                showCompleted ? 'No completed tasks yet' : 'No active tasks',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskCard(task: tasks[index]);
        },
      );
    });
  }
}