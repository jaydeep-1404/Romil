import 'package:flutter/material.dart';

class GameStatusText extends StatelessWidget {
  final String? winner;
  final bool isDraw;
  final bool isBot;
  final bool isPlayerTurn;
  final bool isXNext;

  const GameStatusText({
    super.key,
    required this.winner,
    required this.isDraw,
    required this.isBot,
    required this.isPlayerTurn,
    required this.isXNext,
  });

  @override
  Widget build(BuildContext context) {
    String message;

    if (winner != null) {
      if (isBot) {
        message = winner == 'X' ? "🎉 You Win!" : "Bot Wins! 🤖";
      } else {
        message = "🎉 Player $winner Wins!";
      }
    } else if (isDraw) {
      message = "It's a Draw! 🤝";
    } else {
      message = isBot
          ? (isPlayerTurn ? "Your Turn (X)" : "Bot's Turn (O)")
          : "Player ${isXNext ? "X" : "O"}'s Turn";
    }

    return Text(
      message,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: winner != null
            ? Colors.green
            : isDraw
            ? Colors.orange
            : Colors.black87,
      ),
      textAlign: TextAlign.center,
    );
  }
}
