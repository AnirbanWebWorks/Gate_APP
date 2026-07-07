import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class NotesScreen extends ConsumerStatefulWidget {
  const NotesScreen({super.key});

  @override
  ConsumerState<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends ConsumerState<NotesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final notes = state.notes
        .where((note) =>
            note.title.toLowerCase().contains(_query.toLowerCase()) ||
            note.subject.toLowerCase().contains(_query.toLowerCase()) ||
            note.tags.join(' ').toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Subject Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addNoteDialog(context),
        child: const Icon(Icons.note_add_outlined),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search notes, tags, subjects, PDFs, voice notes...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 16),
          ...notes.map(
            (note) => Card(
              child: ListTile(
                title: Text(note.title),
                subtitle: Text('${note.subject} • ${note.tags.join(', ')}\n${note.content}'),
                isThreeLine: true,
                trailing: IconButton(
                  onPressed: () => ref.read(appControllerProvider.notifier).toggleFavoriteNote(note.id),
                  icon: Icon(note.isFavorite ? Icons.star : Icons.star_border),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addNoteDialog(BuildContext context) async {
    final title = TextEditingController();
    final subject = TextEditingController();
    final content = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create note'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: subject, decoration: const InputDecoration(labelText: 'Subject')),
              const SizedBox(height: 12),
              TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
              const SizedBox(height: 12),
              TextField(
                controller: content,
                maxLines: 5,
                decoration: const InputDecoration(labelText: 'Content'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (title.text.trim().isEmpty || subject.text.trim().isEmpty) {
                return;
              }
              await ref.read(appControllerProvider.notifier).addNote(
                    title.text.trim(),
                    subject.text.trim(),
                    content.text.trim(),
                  );
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
