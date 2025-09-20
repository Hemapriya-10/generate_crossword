import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models.dart';

final sizeProvider = StateProvider<({int width, int height})>((ref) {
  return (width: 15, height: 15);
});

final wordsProvider = StateProvider<List<String>>((ref) => [
  'CROSSWORD', 'PUZZLE', 'FLUTTER', 'DART', 'GRID', 'WIDGET', 'STATE',
]);

final crosswordProvider = StateProvider<Crossword?>((ref) => null);

final generationBusyProvider = StateProvider<bool>((ref) => false);

final generatorProvider = Provider<Generator>((ref) {
  final s = ref.watch(sizeProvider);
  return Generator(width: s.width, height: s.height);
});

Future<void> generateCrossword(WidgetRef ref) async {
  ref.read(generationBusyProvider.notifier).state = true;
  try {
    final gen = ref.read(generatorProvider);
    final words = ref.read(wordsProvider);
    final cw = gen.generate(words);
    ref.read(crosswordProvider.notifier).state = cw;
  } finally {
    ref.read(generationBusyProvider.notifier).state = false;
  }
}
