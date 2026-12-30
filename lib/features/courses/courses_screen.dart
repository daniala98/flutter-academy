import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) => const _SimplePage(
    title: 'مسیر یادگیری',
    subtitle: 'دوره‌ها و فصل‌های آموزشی در این بخش قرار می‌گیرند.',
    icon: Icons.menu_book_rounded,
  );
}

class _SimplePage extends StatelessWidget {
  const _SimplePage({required this.title, required this.subtitle, required this.icon});
  final String title;
  final String subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 56, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 16), Text(title, style: Theme.of(context).textTheme.headlineSmall), const SizedBox(height: 8), Text(subtitle, textAlign: TextAlign.center)])));
}
