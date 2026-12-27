import 'dart:async';

import 'package:samjho_client/samjho_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_class.dart';

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key, required this.code});
  final String code;

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  late final LiveClass live = LiveClass(widget.code);
  String? _lang;
  bool _picking = false;
  bool _showOriginal = false;
  String? _studentId;
  int _cooldown = 0;
  Timer? _cooldownTimer;
  final _scroll = ScrollController();
  int _seen = 0;

  @override
  void initState() {
    super.initState();
    LocalStore.studentId().then((id) => _studentId = id);
    LocalStore.language().then((l) {
      if (l != null) _pick(l);
    });
    live.addListener(_autoScroll);
  }

  void _autoScroll() {
    if (live.captions.length == _seen) return;
    _seen = live.captions.length;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    live.removeListener(_autoScroll);
    live.dispose();
    super.dispose();
  }

  Future<void> _pick(String lang) async {
    setState(() => _picking = true);
    try {
      await client.lesson.pickLanguage(live.code, lang);
      await LocalStore.saveLanguage(lang);
      setState(() => _lang = lang);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  Future<void> _lost() async {
    final id = _studentId;
    if (id == null || live.captions.isEmpty || _cooldown > 0) return;
    setState(() => _cooldown = 10);
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() => _cooldown--);
      if (_cooldown <= 0) t.cancel();
    });
    try {
      await client.lesson.lost(live.code, id, live.captions.last.seq);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Sent anonymously. Your teacher sees which part lost the room.',
            ),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListenableBuilder(
          listenable: live,
          builder: (_, _) =>
              Text(live.title.isEmpty ? 'Class ${live.code}' : live.title),
        ),
        actions: [
          if (_lang != null)
            TextButton(
              onPressed: () => setState(() => _lang = null),
              child: Text(languageNames[_lang]!),
            ),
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
      body: ListenableBuilder(
        listenable: live,
        builder: (context, _) {
          if (live.error != null) {
            return PageBody(child: Text(live.error!));
          }
          if (_lang == null) return _picker(context);
          return _captions(context);
        },
      ),
      floatingActionButton: _lang == null
          ? null
          : ListenableBuilder(
              listenable: live,
              builder: (context, _) => live.status == 'ended'
                  ? const SizedBox.shrink()
                  : SizedBox(
                      width: 260,
                      height: 64,
                      child: FloatingActionButton.extended(
                        key: const Key('lost'),
                        backgroundColor: _cooldown > 0 ? Colors.grey : lostRed,
                        foregroundColor: Colors.white,
                        onPressed: _cooldown > 0 ? null : _lost,
                        icon: const Text('😕', style: TextStyle(fontSize: 28)),
                        label: Text(
                          _cooldown > 0 ? 'Sent · $_cooldown' : "I'm lost",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _picker(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return PageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Pick your language', style: t.headlineSmall),
          const SizedBox(height: 4),
          Text(
            'Captions of what your teacher says appear in this language. '
            'This recorded class has 5; the full app has 12.',
            style: t.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final e in languageNames.entries.where(
                (e) => live.languages.contains(e.key),
              ))
                SizedBox(
                  width: 150,
                  child: OutlinedButton(
                    key: Key('lang-${e.key}'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: _picking ? null : () => _pick(e.key),
                    child: Column(
                      children: [
                        Text(e.value, style: t.titleMedium),
                        Text(languageEnglish[e.key]!, style: t.bodySmall),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _text(CaptionView c) {
    final lang = _lang!;
    return c.translations[lang] ??
        (c.sourceLang == lang ? c.source : '${c.source}  (original)');
  }

  Widget _captions(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final ended = live.status == 'ended';
    final caps = live.captions;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      ended
                          ? 'Class ended.'
                          : caps.isEmpty
                          ? 'Waiting for your teacher to start speaking…'
                          : 'Live captions',
                      style: t.titleMedium,
                    ),
                  ),
                  const Text('Original'),
                  Switch(
                    value: _showOriginal,
                    onChanged: (v) => setState(() => _showOriginal = v),
                  ),
                ],
              ),
              if (live.notice != null) Text(live.notice!, style: t.bodySmall),
              const SizedBox(height: 8),
              for (var i = 0; i < caps.length; i++)
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: i == caps.length - 1 ? 1 : 0.6,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _text(caps[i]),
                          style:
                              (i == caps.length - 1
                                      ? t.headlineSmall
                                      : t.titleLarge)!
                                  .copyWith(height: 1.35),
                        ),
                        if (_showOriginal && caps[i].sourceLang != _lang)
                          Text(
                            caps[i].source,
                            style: t.bodyMedium!.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              if (ended) ...[
                const Divider(height: 32),
                RecapView(live: live, lang: _lang!),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
