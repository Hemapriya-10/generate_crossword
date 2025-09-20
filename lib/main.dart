import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/crossword_puzzle_app.dart';

void main() {
  runApp(const ProviderScope(child: CrosswordAppRoot()));
}

class CrosswordAppRoot extends StatelessWidget {
  const CrosswordAppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crossword Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blueGrey,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: const CrosswordPuzzleApp(),
    );
  }
}
