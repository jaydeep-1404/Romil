enum Difficulty { easy, medium, hard, impossible }

extension DifficultyExtension on Difficulty {
  String get label {
    switch (this) {
      case Difficulty.easy:
        return 'Easy';
      case Difficulty.medium:
        return 'Medium';
      case Difficulty.hard:
        return 'Hard';
      case Difficulty.impossible:
        return '⚡ IMPOSSIBLE ⚡';
    }
  }

  String get description {
    switch (this) {
      case Difficulty.easy:
        return "Good for beginners";
      case Difficulty.medium:
        return "Balanced challenge";
      case Difficulty.hard:
        return "Maximum difficulty";
      case Difficulty.impossible:
        return "🤖 NEVER LOSES - UNBEATABLE!";
    }
  }

  String get emoji {
    switch (this) {
      case Difficulty.easy:
        return "🟢";
      case Difficulty.medium:
        return "🟡";
      case Difficulty.hard:
        return "🔴";
      case Difficulty.impossible:
        return "💀";
    }
  }

// You can add colors later for UI use
}
