
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/stats_controller.dart';
import '../Controllers/task_controller.dart';
import '../Controllers/ThemeController.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final statsController = Get.find<StatsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _buildSection(
            context,
            'Appearance',
            [
              Obx(() => SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Switch between light and dark theme'),
                secondary: Icon(
                  themeController.isDarkMode.value
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                value: themeController.isDarkMode.value,
                onChanged: (_) => themeController.toggleTheme(),
              )),
            ],
          ),
          _buildSection(
            context,
            'Data',
            [
              ListTile(
                leading: const Icon(Icons.delete_forever, color: Colors.red),
                title: const Text('Reset All Data'),
                subtitle: const Text('Delete all tasks, progress, and achievements'),
                onTap: () => _showResetDialog(context, statsController),
              ),
            ],
          ),
          _buildSection(
            context,
            'About',
            [
              const ListTile(
                leading: Icon(Icons.info),
                title: Text('Version'),
                subtitle: Text('1.0.0'),
              ),
              const ListTile(
                leading: Icon(Icons.rocket_launch),
                title: Text('DoRise'),
                subtitle: Text('Rise to Productivity'),
              ),
              const ListTile(
                leading: Icon(Icons.privacy_tip),
                title: Text('Privacy'),
                subtitle: Text('100% Offline - Zero Permissions'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(children: children),
        ),
      ],
    );
  }

  void _showResetDialog(BuildContext context, StatsController statsController) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Data?'),
        content: const Text(
          'This will permanently delete all your tasks, progress, and achievements. '
              'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () async {
              await statsController.resetStats();
              Get.find<TaskController>().loadTasks();
              Navigator.pop(context);
              Get.snackbar(
                'Reset Complete',
                'All data has been cleared',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            },
            child: const Text('RESET', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}