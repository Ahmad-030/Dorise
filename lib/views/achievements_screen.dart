
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/stats_controller.dart';
import '../widgets/achievement_card.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statsController = Get.find<StatsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
      ),
      body: Obx(() {
        final achievements = statsController.achievements;
        final unlockedCount = achievements.where((a) => a.isUnlocked).length;

        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    '$unlockedCount / ${achievements.length}',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Achievements Unlocked',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: achievements.length,
                itemBuilder: (context, index) {
                  return AchievementCard(achievement: achievements[index]);
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}