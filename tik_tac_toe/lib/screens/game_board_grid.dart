import 'package:flutter/material.dart';
import 'package:tik_tac_toe/screens/splash_screen.dart';
import '../models/game_state.dart';
import 'game_screen.dart';
import 'home_screen.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F0F0),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/game': (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          if (args is GameState) {
            return GameScreen(gameState: args);
          } else {
            return const HomeScreen(); // fallback
          }
        },
      },
    );
  }
}
