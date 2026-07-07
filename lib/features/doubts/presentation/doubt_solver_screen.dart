import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class DoubtSolverScreen extends ConsumerStatefulWidget {
  const DoubtSolverScreen({super.key});

  @override
  ConsumerState<DoubtSolverScreen> createState() => _DoubtSolverScreenState();
}

class _DoubtSolverScreenState extends ConsumerState<DoubtSolverScreen> {
  final _controller = TextEditingController();
  String? _answer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Doubt Solver')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Type, speak, or upload an image in the next phase. This screen already structures the output format for concept, formula, solution, alternative method, mistakes, and difficulty.'),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: const InputDecoration(hintText: 'Ask your doubt'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              final response = ref.read(aiPlannerProvider).solveDoubt(_controller.text.trim());
              setState(() {
                _answer = 'Concept: ${response.concept}\n\nFormula: ${response.formula}\n\nSolution: ${response.solution}\n\nAlternative: ${response.alternativeMethod}\n\nCommon mistakes: ${response.commonMistakes}\n\nDifficulty: ${response.difficulty}';
              });
            },
            child: const Text('Solve'),
          ),
          if (_answer != null) ...[
            const SizedBox(height: 16),
            SelectableText(_answer!),
          ],
        ],
      ),
    );
  }
}
