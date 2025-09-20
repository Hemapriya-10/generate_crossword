
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'crossword_generator_widget.dart';
import 'crossword_puzzle_widget.dart';
import 'puzzle_completed_widget.dart';

class CrosswordPuzzleApp extends ConsumerWidget {
  const CrosswordPuzzleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cw = ref.watch(crosswordProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crossword Generator'),
        actions: [
          IconButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const _SettingsDialog(),
            ),
            icon: const Icon(Icons.settings),
            tooltip: 'Grid size',
          ),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              children: const [
                Expanded(child: CrosswordGeneratorWidget()),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 3,
            child: cw == null
                ? const Center(child: Text('No puzzle yet. Generate one →'))
                : CrosswordPuzzleWidget(crossword: cw),
          )
        ],
      ),
    );
  }
}

class _SettingsDialog extends ConsumerWidget {
  const _SettingsDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = ref.watch(sizeProvider);
    final controllerW = TextEditingController(text: size.width.toString());
    final controllerH = TextEditingController(text: size.height.toString());

    return AlertDialog(
      title: const Text('Grid size'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controllerW,
            decoration: const InputDecoration(labelText: 'Width'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: controllerH,
            decoration: const InputDecoration(labelText: 'Height'),
            keyboardType: TextInputType.number,
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            final w = int.tryParse(controllerW.text) ?? size.width;
            final h = int.tryParse(controllerH.text) ?? size.height;
            ref.read(sizeProvider.notifier).state = (width: w.clamp(5, 40), height: h.clamp(5, 40));
            Navigator.pop(context);
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
