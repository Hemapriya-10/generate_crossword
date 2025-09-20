import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models.dart';
import 'puzzle_completed_widget.dart';

class CrosswordPuzzleWidget extends ConsumerWidget {
  final Crossword crossword;
  const CrosswordPuzzleWidget({super.key, required this.crossword});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = crossword.width;
    final height = crossword.height;

    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 2.0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int y = 0; y < height; y++)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int x = 0; x < width; x++)
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      color: crossword.charAt(x, y) == null
                          ? Theme.of(context).colorScheme.surface
                          : Theme.of(context).colorScheme.secondaryContainer.withOpacity(0.1),
                    ),
                    child: Text(
                      crossword.charAt(x, y) ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 12),
          if (crossword.isFilled) const PuzzleCompletedWidget(),
        ],
      ),
    );
  }
}
