import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';

class CrosswordGeneratorWidget extends ConsumerWidget {
  const CrosswordGeneratorWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = ref.watch(wordsProvider);
    final busy = ref.watch(generationBusyProvider);
    final controller = TextEditingController(text: words.join('\n'));

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Word list (one per line):', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(
            child: TextField(
              controller: controller,
              expands: true,
              maxLines: null,
              minLines: null,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter words...',
              ),
              onChanged: (s) {
                final list = s.split(RegExp(r'\r?\n')).where((e) => e.trim().isNotEmpty).toList();
                ref.read(wordsProvider.notifier).state = list;
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton.icon(
                onPressed: busy
                    ? null
                    : () async {
                        await generateCrossword(ref);
                        final cw = ref.read(crosswordProvider);
                        final placed = cw?.grid.any((row) => row.any((c) => !c.isEmpty)) ?? false;
                        if (!placed && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('No words placed. Try more words or a bigger grid.')),
                          );
                        }
                      },
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Generate'),
              ),
              const SizedBox(width: 12),
              if (busy) const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
