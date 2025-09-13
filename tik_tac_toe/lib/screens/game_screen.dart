import 'package:flutter/material.dart';
import '../models/game_state.dart';

class GameScreen extends StatelessWidget {
  final GameState gameState;

  const GameScreen({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game')),
      body: Center(
        child: Text('Game in progress...'),
      ),
    );
  }
}
