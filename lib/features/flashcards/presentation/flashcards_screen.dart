import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class FlashcardsScreen extends ConsumerStatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  ConsumerState<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends ConsumerState<FlashcardsScreen> {
  final Set<String> _revealed = {};

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: state.flashcards
            .map(
              (card) => Card(
                child: ListTile(
                  title: Text(card.question),
                  subtitle: Text(_revealed.contains(card.id) ? card.answer : 'Tap reveal to review the answer'),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        onPressed: () => setState(() => _revealed.contains(card.id) ? _revealed.remove(card.id) : _revealed.add(card.id)),
                        icon: const Icon(Icons.flip),
                      ),
                      IconButton(
                        onPressed: () => ref.read(appControllerProvider.notifier).toggleFlashcardBookmark(card.id),
                        icon: Icon(card.bookmarked ? Icons.bookmark : Icons.bookmark_border),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
