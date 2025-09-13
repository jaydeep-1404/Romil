import 'package:flutter/material.dart';

class PlayerStatsCard extends StatelessWidget {
  final int level;
  final int wins;

  const PlayerStatsCard({
    super.key,
    required this.level,
    required this.wins,
  });

  String getProgressText() {
    if (level < 3) return "Win 3 games to unlock Medium!";
    if (level < 6) return "Win 6+ games to unlock Hard!";
    if (level < 10) return "Win 10+ games to unlock IMPOSSIBLE!";
    return "🏆 MAXIMUM LEVEL ACHIEVED! 🏆";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Level $level", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Wins: $wins", style: TextStyle(color: Colors.grey[700])),
            SizedBox(height: 8),
            Text(
              getProgressText(),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
