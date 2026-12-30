import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(.13),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(Icons.terminal_rounded, color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Flutter Academy', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                  Text('قدم‌به‌قدم تا ساخت اولین اپلیکیشن', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          ],
        ),
        const SizedBox(height: 26),
        Text('سلام، برنامه‌نویس آینده!', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('امروز یک قدم به ساخت محصول خودت نزدیک‌تر شو.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 22),
        _ContinueCard(theme: theme),
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text('مسیرهای یادگیری', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)), TextButton(onPressed: () {}, child: const Text('همه دوره‌ها'))],
        ),
        const SizedBox(height: 12),
        const _CourseTile(icon: Icons.code_rounded, title: 'مقدمات Dart', subtitle: 'از متغیرها تا شی‌گرایی', lessons: '۱۲ درس', progress: .18, locked: false),
        const SizedBox(height: 10),
        const _CourseTile(icon: Icons.widgets_outlined, title: 'Flutter مقدماتی', subtitle: 'ساخت رابط کاربری با Widgetها', lessons: '۱۸ درس', progress: 0, locked: true),
        const SizedBox(height: 10),
        const _CourseTile(icon: Icons.architecture_outlined, title: 'Flutter پیشرفته', subtitle: 'معماری و توسعه اپلیکیشن', lessons: '۲۰ درس', progress: 0, locked: true),
        const SizedBox(height: 10),
        const _CourseTile(icon: Icons.rocket_launch_outlined, title: 'پروژه‌های عملی', subtitle: 'از ایده تا اپلیکیشن واقعی', lessons: '۴ پروژه', progress: 0, locked: true),
      ],
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [theme.colorScheme.primary, const Color(0xFF40318D)], begin: Alignment.topRight, end: Alignment.bottomLeft),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.play_circle_outline, color: Colors.white), SizedBox(width: 8), Text('ادامه یادگیری', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))]),
        const SizedBox(height: 14),
        const Text('اولین قدم‌ها در Dart', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text('درس ۲ · متغیرها و انواع داده', style: TextStyle(color: Colors.white.withOpacity(.82))),
        const SizedBox(height: 16),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: .18, minHeight: 6, backgroundColor: Colors.white24, valueColor: const AlwaysStoppedAnimation(Colors.white))),
        const SizedBox(height: 12),
        const Align(alignment: Alignment.centerLeft, child: Text('۱۸٪ تکمیل شده', style: TextStyle(color: Colors.white, fontSize: 12))),
      ]),
    );
  }
}

class _CourseTile extends StatelessWidget {
  const _CourseTile({required this.icon, required this.title, required this.subtitle, required this.lessons, required this.progress, required this.locked});
  final IconData icon;
  final String title;
  final String subtitle;
  final String lessons;
  final double progress;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: theme.colorScheme.primary.withOpacity(.12), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: theme.colorScheme.primary)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 3),
            Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(height: 7),
            Text(lessons, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
          ])),
          Icon(locked ? Icons.lock_outline : Icons.arrow_forward_ios_rounded, size: 18, color: theme.colorScheme.onSurfaceVariant),
        ]),
      ),
    );
  }
}
