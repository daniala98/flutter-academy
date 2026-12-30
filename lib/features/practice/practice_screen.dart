import 'package:flutter/material.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.code_rounded, size: 56, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 16),
        Text('تمرین‌های برنامه‌نویسی', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        const Text('تمرین‌های تعاملی Dart به‌زودی در این بخش اضافه می‌شوند.', textAlign: TextAlign.center),
      ]),
    ),
  );
}
