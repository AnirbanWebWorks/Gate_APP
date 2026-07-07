import 'package:flutter/material.dart';

class FormulaBookScreen extends StatelessWidget {
  const FormulaBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const formulas = [
      ('Signals', 'Convolution', 'y(t) = x(t) * h(t)'),
      ('Networks', 'Maximum Power Transfer', 'Z_L = Z_th*'),
      ('Maths', 'Bayes Theorem', 'P(A|B) = P(B|A)P(A)/P(B)'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Formula Book')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: formulas
            .map(
              (item) => Card(
                child: ListTile(
                  title: Text('${item.$1} • ${item.$2}'),
                  subtitle: Text(item.$3),
                  trailing: const Icon(Icons.bookmark_border),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
