// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_class.dart';
import 'student_screen.dart';
import 'teacher_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _code = TextEditingController();
  bool _busy = false;

  void _join() {
    final code = _code.text.trim().toUpperCase();
    if (code.length < 4) return;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => StudentScreen(code: code)));
  }

  Future<void> _start() async {
    setState(() => _busy = true);
    try {
      final created = await client.lesson.startDemo();
      await LocalStore.saveTeacherKey(created.code, created.teacherKey);
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => TeacherScreen(code: created.code),
        ),
      );
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      body: PageBody(
        centered: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: brand,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'samjho',
                    style: t.headlineSmall!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'समझो · புரிந்துகொள் · বোঝো',
                    style: t.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Every student hears the class in their own language.',
              style: t.headlineMedium!.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Text(
              'The teacher talks in Hindi, English or Hinglish. Each student '
              'reads live captions in Tamil, Bengali, Marathi or 9 other '
              'languages, and taps "I\'m lost" without raising a hand. The '
              'teacher sees exactly where the room got confused, and after '
              'class everyone gets a recap of those parts in their language.',
              style: t.bodyLarge,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: brand, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Browser-only copy: it replays a class recorded with the '
                    'full app, with captions in 5 languages. There is no '
                    'microphone and no live AI here, and it syncs between tabs '
                    'of this browser, not between devices. The full version '
                    'does all of that on a Serverpod server.',
                    style: t.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () => launchUrl(
                      Uri.parse('https://github.com/TUSHARARORATA/samjho'),
                    ),
                    child: const Text('Code and full version'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('demo'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: _busy ? null : _start,
              icon: const Icon(Icons.play_circle),
              label: const Text('Watch a 1-minute demo class'),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('I\'m a student', style: t.titleLarge),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('joinCode'),
                      controller: _code,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Class code',
                      ),
                      onSubmitted: (_) => _join(),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonalIcon(
                      onPressed: _join,
                      icon: const Icon(Icons.login),
                      label: const Text('Join class'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Built with Flutter and Serverpod for CodeStorm.',
              style: t.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
