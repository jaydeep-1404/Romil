import 'package:flutter/material.dart';
import '../models/difficulty.dart';

class DifficultyButton extends StatelessWidget {
  final Difficulty difficulty;
  final bool isLocked;
  final VoidCallback? onPressed;

  const DifficultyButton({
    super.key,
    required this.difficulty,
    this.isLocked = false,
    this.onPressed,
  });

  Color getColor() {
    switch (difficulty) {
      case Difficulty.easy:
        return Colors.green;
      case Difficulty.medium:
        return Colors.yellow[700]!;
      case Difficulty.hard:
        return Colors.red;
      case Difficulty.impossible:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLocked ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: getColor(),
        padding: const EdgeInsets.symmetric(vertical: 16),
        disabledBackgroundColor: Colors.grey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        children: [
          Text(
            difficulty.label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            difficulty.description,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

