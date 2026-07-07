import 'package:flutter/material.dart';

class PyqScreen extends StatelessWidget {
  const PyqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Algorithms', 'Graphs', '2024', 'Hard', true),
      ('Communication', 'Noise', '2023', 'Medium', false),
      ('Networks', 'Transient analysis', '2022', 'Easy', true),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Previous Year Questions')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: items
            .map(
              (item) => Card(
                child: ListTile(
                  title: Text('${item.$1} • ${item.$2}'),
                  subtitle: Text('Year ${item.$3} • ${item.$4} • ${item.$5 ? 'Solved' : 'Pending'}'),
                  trailing: const Icon(Icons.bookmark_outline),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
