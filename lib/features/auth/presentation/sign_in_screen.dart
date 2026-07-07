import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/widgets/glass_card.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _nameController = TextEditingController(text: 'Aspirant');
  final _emailController = TextEditingController(text: 'aspirant@example.com');
  String _branch = 'CS';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              scheme.primaryContainer.withOpacity(0.8),
              Theme.of(context).scaffoldBackgroundColor,
            ],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: GlassCard(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GATE Companion AI', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(
                      'A production-shaped offline-first study app with Firebase-ready auth, planning, tracking, and analytics.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name')),
                    const SizedBox(height: 12),
                    TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _branch,
                      items: const ['CS', 'EC']
                          .map((branch) => DropdownMenuItem(value: branch, child: Text(branch)))
                          .toList(),
                      onChanged: (value) => setState(() => _branch = value ?? 'CS'),
                      decoration: const InputDecoration(labelText: 'Branch'),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: () async {
                        await ref.read(appControllerProvider.notifier).signIn(
                              name: _nameController.text.trim(),
                              email: _emailController.text.trim(),
                              branch: _branch,
                            );
                      },
                      child: const Text('Continue with Email'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await ref.read(appControllerProvider.notifier).signIn(
                              name: 'Google Aspirant',
                              email: 'google.user@example.com',
                              branch: _branch,
                            );
                      },
                      icon: const Icon(Icons.account_circle_outlined),
                      label: const Text('Continue with Google'),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Forgot password, email verification, and persistent login are represented through the repository flow and can be connected to live Firebase Auth after FlutterFire setup.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
