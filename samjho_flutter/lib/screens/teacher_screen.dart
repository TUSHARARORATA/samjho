import 'package:samjho_client/samjho_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_class.dart';
import '../widgets/mic.dart';
import '../widgets/timeline.dart';

class TeacherScreen extends StatefulWidget {
  const TeacherScreen({super.key, required this.code, this.demo = false});
  final String code;
  final bool demo;

  @override
  State<TeacherScreen> createState() => _TeacherScreenState();
}

class _TeacherScreenState extends State<TeacherScreen> {
  late final LiveClass live = LiveClass(widget.code);
  String? _key;
  bool _loaded = false;
  TeacherMic? _mic;
  bool _micBusy = false;
  bool _ending = false;
  final _typed = TextEditingController();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    LocalStore.teacherKey(live.code).then(
      (k) => setState(() {
        _key = k;
        _loaded = true;
        if (k != null) _mic = TeacherMic(live.code, k);
      }),
    );
  }

  @override
  void dispose() {
    _mic?.dispose();
    live.dispose();
    super.dispose();
  }

  Future<void> _toggleMic() async {
    final mic = _mic;
    if (mic == null) return;
    setState(() => _micBusy = true);
    try {
      if (mic.isOn) {
        await mic.stop();
      } else {
        await mic.start(
          onError: (e) {
            if (mounted) {
              showError(context, e);
              setState(() {});
            }
          },
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is StateError
                  ? e.message
                  : 'Could not start the microphone: $e',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _micBusy = false);
    }
  }

  Future<void> _send() async {
    final text = _typed.text.trim();
    if (text.isEmpty || _key == null) return;
    setState(() => _sending = true);
    try {
      await client.lesson.typeLine(live.code, _key!, text);
      _typed.clear();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _end() async {
    if (_key == null) return;
    setState(() => _ending = true);
    try {
      await _mic?.stop();
      await client.lesson.endClass(live.code, _key!);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _ending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListenableBuilder(
          listenable: live,
          builder: (_, _) => Text(
            live.title.isEmpty
                ? 'Class ${live.code}'
                : '${live.title} · ${live.code}',
          ),
        ),
        actions: [
          ListenableBuilder(
            listenable: live,
            builder: (_, _) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: LiveDot(
                live: live.connected,
                ended: live.status == 'ended',
              ),
            ),
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListenableBuilder(
              listenable: live,
              builder: (context, _) {
                if (live.error != null) {
                  return PageBody(child: Text(live.error!));
                }
                if (_key == null) {
                  return PageBody(
                    child: Text(
                      'This browser is not the teacher of class ${live.code}. '
                      'Students join at ${appLink('join', live.code)}',
                    ),
                  );
                }
                return PageBody(maxWidth: 1100, child: _body(context));
              },
            ),
    );
  }

  Widget _body(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width > 900;
    final ended = live.status == 'ended';

    final micCard = Card(
      color: night,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.demo)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'DEMO: a recorded real class is replaying. Open the student '
                  'view (QR or link) on your phone and tap "I\'m lost".',
                  style: t.bodyMedium!.copyWith(color: Colors.amberAccent),
                ),
              ),
            if (!ended && !widget.demo) ...[
              StreamBuilder<double>(
                stream: _mic?.level.stream,
                builder: (context, snap) {
                  final on = _mic?.isOn ?? false;
                  final lvl = on ? (snap.data ?? 0) : 0.0;
                  return Column(
                    children: [
                      FilledButton.icon(
                        key: const Key('mic'),
                        style: FilledButton.styleFrom(
                          backgroundColor: on ? lostRed : brand,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          textStyle: t.titleLarge!.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        onPressed: _micBusy ? null : _toggleMic,
                        icon: Icon(on ? Icons.stop_circle : Icons.mic),
                        label: Text(on ? 'Stop' : 'Start speaking'),
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: lvl,
                        minHeight: 6,
                        color: Colors.lightGreenAccent,
                        backgroundColor: Colors.white12,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        on
                            ? 'Listening. Each line appears a few seconds after you pause.'
                            : 'Speak in Hindi, English or Hinglish. Pause between sentences.',
                        style: t.bodySmall!.copyWith(color: Colors.white70),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _typed,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Or type a line (noisy room, no mic)',
                        hintStyle: TextStyle(color: Colors.white54),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white24),
                        ),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sending ? null : _send,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "I'M LOST",
                    style: t.labelLarge!.copyWith(
                      color: lostRed,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                Text(
                  '${live.lostTotal}',
                  key: const Key('lostTotal'),
                  style: t.displaySmall!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            Text(
              live.languages.isEmpty
                  ? 'No students yet'
                  : 'Captions in: ${live.languages.map((l) => languageEnglish[l]).join(', ')}',
              style: t.bodyMedium!.copyWith(color: Colors.white70),
            ),
            if (live.notice != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  live.notice!,
                  style: t.bodySmall!.copyWith(color: Colors.amberAccent),
                ),
              ),
            const SizedBox(height: 12),
            if (!ended)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white38),
                ),
                onPressed: _ending || widget.demo ? null : _end,
                icon: const Icon(Icons.flag),
                label: Text(
                  _ending ? 'Making the recap…' : 'End class & make recap',
                ),
              ),
          ],
        ),
      ),
    );

    final joinLink = appLink('join', live.code);
    final share = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(6),
              child: QrImageView(data: joinLink, size: 110),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Students scan or enter', style: t.bodyMedium),
                  SelectableText(
                    live.code,
                    style: t.headlineMedium!.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 4,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: joinLink));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Student link copied')),
                      );
                    },
                    icon: const Icon(Icons.link),
                    label: const Text('Copy student link'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final timeline = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Where the room got lost', style: t.titleMedium),
            const SizedBox(height: 8),
            ConfusionTimeline(captions: live.captions),
          ],
        ),
      ),
    );

    final feed = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('What you said', style: t.titleMedium),
            const SizedBox(height: 8),
            if (live.captions.isEmpty)
              Text(
                widget.demo ? 'Starting…' : 'Nothing yet.',
                style: t.bodyMedium,
              ),
            for (final c in live.captions.reversed.take(12))
              _LineTile(c: c, languages: live.languages),
          ],
        ),
      ),
    );

    final recap = ended
        ? Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: RecapView(
                live: live,
                lang: 'en',
                onRetry: _key == null
                    ? null
                    : () => client.lesson.makeRecap(live.code, _key!),
              ),
            ),
          )
        : const SizedBox.shrink();

    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          micCard,
          recap,
          timeline,
          share,
          feed,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Column(children: [micCard, const SizedBox(height: 8), share]),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [recap, timeline, feed],
          ),
        ),
      ],
    );
  }
}

class _LineTile extends StatelessWidget {
  const _LineTile({required this.c, required this.languages});
  final CaptionView c;
  final List<String> languages;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final others = languages.where((l) => l != c.sourceLang).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 28, child: Text('${c.seq}', style: t.labelMedium)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.source, style: t.bodyLarge),
                if (others.isNotEmpty)
                  Text(
                    others
                        .where((l) => c.translations[l] != null)
                        .map((l) => '${languageNames[l]}: ${c.translations[l]}')
                        .join('   ·   '),
                    style: t.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          if (c.lost > 0)
            Chip(
              label: Text('${c.lost} lost'),
              backgroundColor: lostRed.withValues(alpha: 0.15),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}
