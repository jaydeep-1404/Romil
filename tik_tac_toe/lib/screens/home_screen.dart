import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // For example: Navigate to game screen with dummy GameState or just show a message
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Game screen not implemented yet!')),
            );
          },
          child: const Text('Start Game'),
        ),
      ),
    );
  }
}
