import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CircleAvatar(radius: 34, backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Icon(Icons.person_outline, size: 36, color: Theme.of(context).colorScheme.primary)),
        const SizedBox(height: 16),
        Text('پروفایل یادگیرنده', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        const Text('پیشرفت دوره‌ها و وضعیت اشتراک در نسخه‌های بعدی اضافه می‌شود.', textAlign: TextAlign.center),
      ]),
    ),
  );
}
