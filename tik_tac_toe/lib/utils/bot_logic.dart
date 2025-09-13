import 'dart:math';
import '../models/difficulty.dart';
import 'game_utils.dart';

int? getBotMove({
  required List<String?> board,
  required Difficulty difficulty,
  required int gridSize,
}) {
  final availableMoves = getAvailableMoves(board);

  if (availableMoves.isEmpty) return null;

  switch (difficulty) {
    case Difficulty.easy:
      return _easyBotMove(board, availableMoves, gridSize);
    case Difficulty.medium:
      return _mediumBotMove(board, availableMoves, gridSize);
    case Difficulty.hard:
      return _hardBotMove(board, availableMoves, gridSize);
    case Difficulty.impossible:
      return _impossibleBotMove(board, gridSize);
  }
}

// ========== Easy Bot ==========
int _easyBotMove(List<String?> board, List<int> moves, int size) {
  if (Random().nextDouble() < 0.3) {
    for (int move in moves) {
      final test = [...board];
      test[move] = 'O';
      if (checkWinner(test, size) == 'O') return move;
    }
  }
  return moves[Random().nextInt(moves.length)];
}

// ========== Medium Bot ==========
int _mediumBotMove(List<String?> board, List<int> moves, int size) {
  // Try to win
  for (int move in moves) {
    final test = [...board];
    test[move] = 'O';
    if (checkWinner(test, size) == 'O') return move;
  }

  // Try to block
  if (Random().nextDouble() < 0.7) {
    for (int move in moves) {
      final test = [...board];
      test[move] = 'X';
      if (checkWinner(test, size) == 'X') return move;
    }
  }

  return moves[Random().nextInt(moves.length)];
}

// ========== Hard Bot ==========
int _hardBotMove(List<String?> board, List<int> moves, int size) {
  for (int move in moves) {
    final test = [...board];
    test[move] = 'O';
    if (checkWinner(test, size) == 'O') return move;
  }

  for (int move in moves) {
    final test = [...board];
    test[move] = 'X';
    if (checkWinner(test, size) == 'X') return move;
  }

  final center = (size * size) ~/ 2;
  if (moves.contains(center)) return center;

  final corners = size == 3 ? [0, 2, 6, 8] : [0, 3, 12, 15];
  final cornerMoves = corners.where((c) => moves.contains(c)).toList();
  if (cornerMoves.isNotEmpty) {
    return cornerMoves[Random().nextInt(cornerMoves.length)];
  }

  return moves[Random().nextInt(moves.length)];
}

// ========== Impossible Bot (Minimax) ==========
int _impossibleBotMove(List<String?> board, int size) {
  final moves = getAvailableMoves(board);
  int bestMove = moves.first;
  int bestScore = -9999;

  for (int move in moves) {
    final testBoard = [...board];
    testBoard[move] = 'O';
    int score = _minimax(testBoard, 0, false, size);
    if (score > bestScore) {
      bestScore = score;
      bestMove = move;
    }
  }

  return bestMove;
}

int _minimax(List<String?> board, int depth, bool isMax, int size) {
  String? winner = checkWinner(board, size);
  if (winner == 'O') return 10 - depth;
  if (winner == 'X') return depth - 10;
  if (board.every((s) => s != null)) return 0;

  final moves = getAvailableMoves(board);
  if (isMax) {
    int maxScore = -9999;
    for (int move in moves) {
      final newBoard = [...board];
      newBoard[move] = 'O';
      int score = _minimax(newBoard, depth + 1, false, size);
      maxScore = max(maxScore, score);
    }
    return maxScore;
  } else {
    int minScore = 9999;
    for (int move in moves) {
      final newBoard = [...board];
      newBoard[move] = 'X';
      int score = _minimax(newBoard, depth + 1, true, size);
      minScore = min(minScore, score);
    }
    return minScore;
  }
}
