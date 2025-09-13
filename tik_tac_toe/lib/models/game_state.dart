import 'difficulty.dart';

enum GameMode { select, multiplayer, bot }

class GameState {
  final List<String?> board;
  final bool isXNext;
  final bool isPlayerTurn;
  final String? winner;
  final GameMode gameMode;
  final int gridSize;
  final Difficulty? difficulty;
  final int playerLevel;
  final int wins;

  GameState({
    required this.board,
    required this.isXNext,
    required this.isPlayerTurn,
    required this.winner,
    required this.gameMode,
    required this.gridSize,
    this.difficulty,
    required this.playerLevel,
    required this.wins,
  });

  GameState.initial(int gridSize)
      : board = List.filled(gridSize * gridSize, null),
        isXNext = true,
        isPlayerTurn = true,
        winner = null,
        gameMode = GameMode.select,
        gridSize = gridSize,
        difficulty = null,
        playerLevel = 1,
        wins = 0;

  bool get isDraw => winner == null && board.every((cell) => cell != null);

  GameState copyWith({
    List<String?>? board,
    bool? isXNext,
    bool? isPlayerTurn,
    String? winner,
    GameMode? gameMode,
    int? gridSize,
    Difficulty? difficulty,
    int? playerLevel,
    int? wins,
  }) {
    return GameState(
      board: board ?? this.board,
      isXNext: isXNext ?? this.isXNext,
      isPlayerTurn: isPlayerTurn ?? this.isPlayerTurn,
      winner: winner ?? this.winner,
      gameMode: gameMode ?? this.gameMode,
      gridSize: gridSize ?? this.gridSize,
      difficulty: difficulty ?? this.difficulty,
      playerLevel: playerLevel ?? this.playerLevel,
      wins: wins ?? this.wins,
    );
  }
}
